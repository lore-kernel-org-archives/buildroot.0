Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9946606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CHQIxmAV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b6xhHGMi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA19580C9F;
	Sat, 26 Dec 2026 15:45:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id km_6bm8PzsHH; Sat, 26 Dec 2026 15:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E1B7F80C7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299959;
	b=F7ouFglKuEiRb3UhBoTEt0pgeIG8F2BikyHLD+eA1rQl6GaOpSmF5LAnIktC8bRuqf3G
	 GsrUBIrvP2gMdwxnzQ9rCiz5GOfabgMJp7V00kKn4YMh1fRutgzZDdHIqvjyGwdeNS+y3
	 ++IiT3ExPrkFjOxFumAnS2iPp9xJLiyN7quFfXzBu7oVoVdIKkBU231zmzJ6JyH7GJ137
	 wYpQce9nZukp9OGoJaa7ZkVQejmT6LvO150yZk7+Ei/lXwL9bUS9+TGKLkt//Au1lB2N8
	 MVeHLfsI2d1ugVoDDrACmSNfHjxRBHk2067mcMg4g7FhLbzQg1gAn3VXW3Qv3+RZuKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ta00q94Oeb3j9/S2GID+AnhVauyo3JvdffXBOMrjSVo=;
	b=HuHVgDvc9MkeOZXrCoAYXo9lecZN8NosCiXDuEBUYWv7CQA/V9WD7ekMRNupogI9ghDh
	 unH+Y+QOJH2n1+rMIK8bA02ob78egyNt8STBYKe40eckq60ZFMTPcRr55VsEZPqMWR91H
	 GeaaEEFMo17J7pcIaCFSdR4FM8Hqjq15XAmAFflTXEJZ3dAuWmj1BerZR766fH3PTgcFo
	 mRH+KRgFzXz6nEPYawyVFU9ggrAKzQHcWkjOAoG/6YNrz41ZHZwxu/JQ158A2wlaMJgsO
	 V3AO11ldCMqqHmTpsudDt90T3ZX7up1AOUEPgpqqJSOz+ZZKLI66COn6tUjgvhGNjDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299959;
	bh=ta00q94Oeb3j9/S2GID+AnhVauyo3JvdffXBOMrjSVo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CHQIxmAV/dUhcI1DrPnZvAzhXPsTLRle8vuSh0jVmwJ/2RMDccEE5ekFd42qrrRN+
	 KvDjjwnLBC4GieXjH1CDHAibOp2mYjNNO85RaGImPheM+iMWDpVM6HNf+Fk/oTIPdR
	 h0wSE+zTOUN70U8Up4BLzh6Dbw6iU0GFaBnq5R8vle7Zj0FJuC2jJDM+fwUDsr0+y3
	 YxrMTHkG8dg3JKhjump+PwZrC9yqM1OvmMw6rhhXw0FOy+/9lyp4XMAvjwg/f6HGPM
	 bjosp6bWSw27KHvIiimMac+MzDFdHyxh7d+JAJDz6AkJu+z1mU556/8HAyO2q3Xao0
	 iGz7tuUrne6Eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1B7F80C7E;
	Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 68E5D22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4F7AE60616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dJQ0IXrOLC3u for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7A812605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=b6xhHGMi
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7A812605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:55 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxxx8D2Fct6mhTxyxIZyK; Sat, 26 Dec 2026 16:45:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299955; bh=rw1vmYof8MEhRlrVAT9bm0j+Ar9ZpmeLOMCPyc9XYVI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=b6xhHGMi+I/qwPYhegHSEs7BZ2WRoE3A4fAF6FIwO5TrdrMTAL+aEVrSqqiebjDMi
 l5OLX2ASWaLMvVoQOfwErcLq1Rut71W/29cJIYxYQA5/Lw8iUWIPppzhbZK7uXNbWY
 toJesmuobMfylrT1nwxKyJIm1FDFfc8/LDYZ8yG36bvAiG93vXd8KJj34zwVzGNgg/
 qJ67TnNOrLet/8EeYGPwdsu9iR0a+7K2TK6u/hhBtmtfZBglsWpgNDLvnK63MbSIOi
 fhuvemjdO7J4WdQOF9vw41ef5YaM8UxQNjOAXHhuxAsak+cn4fuQyfCuS8Nsq+ameB
 cJoGQxALcrm/w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: sebastien.szymanski@armadeus.com
Cc: buildroot@buildroot.org, bisson.gary@gmail.com, tuzakli.refik@gmail.com,
 arnout@rnout.be
In-Reply-To: <20261117-imx-fix-ddr-choices-v1-1-609ff9c3afd2@armadeus.com>
References: <20261117-imx-fix-ddr-choices-v1-0-609ff9c3afd2@armadeus.com>
 <20261117-imx-fix-ddr-choices-v1-1-609ff9c3afd2@armadeus.com>
Date: Sat, 26 Dec 2026 16:45:54 +0100
Message-ID: <179829995498.3125045.13010843838754318672@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI0K179nUlSETGOCKnvBSnw95Pu6Rs6XttIBSfUy/E28PqxnWbb3Hq5z3zn+NMILWUI0j7EIpG6uw+tu/7b44bMEv+PGxIUcVj766DQW7KKMgq24izVE
 34PD1WFlA5Sz0UH3VA8ZSAeEIfdHaKFxBAOpkqumBL5pc6x+oidXLyRd5aJZCFKLOutCsTWAYe16H+0pcCedJezxrYqeDj8rywP31NzxecUN/8Mfq2H1M7T2
 ZvaGWyjjLf1SKhT/KpwpNl2Sop1ignYaAKPCfqq7VQC+WOEAgTEG68+4u0WmAiAAsFXjxP4uvAPY3h62BKHiYvdfHvrk54dMnYZOw0W6VDJc9O17JVZ7IrR0
 Wa3VQxKPSFvUy+pJJFBp66sKEF6DnQ==
Subject: Re: [Buildroot] [PATCH 1/2] package/freescale-imx: Forbid DDR3
 selection for i.MX8MP
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU8OpYmFzdGllbiwKCj4gKwlkZXBlbmRzIG9uICFCUjJfUEFDS0FHRV9GUkVFU0NBTEVfSU1Y
X1BMQVRGT1JNX0lNWDhNUAoKSSByZXF1ZXN0ZWQgRERSMyBvbiBib3RoIGkuTVg4TVAgYW5kIGku
TVg4TU0uIEFmdGVyIGRlZmNvbmZpZyB0aGUgOE1QCmZlbGwgYmFjayB0byBMUEREUjQgYW5kIHRo
ZSA4TU0ga2VwdCBERFIzLiBJcyB0aGF0IHNpbGVudCBmYWxsYmFjayB3aGF0CndlIHdhbnQgZm9y
IGV4aXN0aW5nIDhNUCBjb25maWd1cmF0aW9ucyB0aGF0IGV4cGxpY2l0bHkgc2V0IEREUjM/CgpU
aGFua3MsCkdpdWxpbwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBz
Oi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
