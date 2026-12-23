Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D90606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M1TCx/X8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ID4HR+sV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC37240C21;
	Wed, 23 Dec 2026 22:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dU7MO0QhgXjC; Wed, 23 Dec 2026 22:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1362D404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066748;
	b=gQzQ9YKFsGAK6cvWIxDxfPbqxt3GQQJsgr3abenmbTr3hSBuwUPsksn9ON5Zk1kQzUHK
	 nK/DLALXC0LFaD1ij6ocvHfSXwGV1F9z+eOmnbsvCE5a2c5Fie+/bdfxX3g+XAvA4Pas4
	 IaUjJ5VXQVFJUEFJ5v3mo39Gpi9tyj4h0sPxu+Fxld5GmqvqDKa8zOOoYTE4h7PFfRpG4
	 oeaURsyB2sOqjnF/zja65q6eqTa5PaImo8dL2qZOrmIwVO3634K2ol0c8ncYzpO/vCm0I
	 D/+cNZcMc3Voy6+01PlF4GL9b601FrhFpedE39VWFnTG+1I2LyrtxPvPgtFosQa5jLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zdk++7HzgLDQueYSFg5dDwYX4cMiyzjQadchrnVMLWg=;
	b=GOCQhuRqWX7BLydHIle9pVfOW4iytcRsAGrvlL//sLHZU8WZOLG/0UlQR5Sj+Y6H/faT
	 po5banXzH6SPgCslhQhY//SMcsfkD47huJbXQqNIN2Y+hujvd1Jors3BSCgK6Ra2fVvxR
	 c7RUX3UiN5hSJfkqhAGplALhwX796lI9l/p5t0zLvhHtCVI+LwM/4PLhLy9y5mmiXGawL
	 9/+cG/EVtPl5dfd0n351Svq11qm0uPBHCOQ6SGeRX51pPvW9VEpwCUF0FWJ8GBEcgJvhQ
	 jTdJF3Ar5cCKBOyfFqaTauyyLGUtJz18K1KHMsxr5n5oVlUvj67BOkE5UINjERtFY3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ID4HR+sV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066748;
	bh=zdk++7HzgLDQueYSFg5dDwYX4cMiyzjQadchrnVMLWg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M1TCx/X8Re9jgGu/VKTmn8ncCOnleBIbCM5pICiO7/3WyYvtvzY8GbUbiz2I9sqbX
	 TKthaectVK3wJNTyeZvj0t//utxrFgFPqpA+0sz311HLnxRN181/GDJnyi+GYUju1H
	 bgvrySleuNUdNvOO+2fnQM2oAkXKl9uV8IbB//Dzq+yzr8zxklWNWIXlUgSiUF1Gnm
	 xFwduLsIsmca9TpmRIRBvguClE5FAeBhtBz4agBAFFZ/ic9rmYatg4M/PemERrL6Eh
	 4Mf3sUWSiP7NWrMcFl2EnQBRklMfuDe42YHvz6RjQlGPd3lIj0ujr5TYeCIpkYL5MT
	 rRhX/E3lR2cSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1362D404F4;
	Wed, 23 Dec 2026 22:59:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C873D6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE5BB40597
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z92uhOTdW2vK for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A1A844013E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ID4HR+sV
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A1A844013E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIXxSi0TFSE1gVIXxPwmI; Wed, 23 Dec 2026 23:59:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066745; bh=Ams0inMS2MjwF8p5kppLcvVQTrTgpm+aU0sgBVfYnDU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ID4HR+sVhWnTSpLgBtrl652ZUFynBanp+ZLRjPlIfIRtcMuUC9pZutEm6T+h3FbOU
 hQtXtKDc76JL+4BewnrGXES9q2KGagE6rByiDb2CUZeaSWB8WPC4/MH5wl9VuaC0oC
 0KJRC/F/eSFvz3DZZafq715NzDMMlP3MXbzRVi59Oqf89kbUXOwicP61LHqmPR+wBj
 zlYvOyd1OEUOmCBmBLW5kwVa6S8OcV8lBSVm6H7IUV0EUbMFzq3Mh6eg91KpgdJhs/
 FFutpcjJQRSq8LB0Hr+NGgNTyt0qTSo6VH5s07JU+l3hhWURtQDFDI248XfIOiwlaq
 WQj4ZPZXrDBaw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Micka=C3=ABl?= Tansorier <mickael.tansorier@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250422141943.51161-3-mickael.tansorier@smile.fr>
References: <20250422141943.51161-1-mickael.tansorier@smile.fr>
 <20250422141943.51161-3-mickael.tansorier@smile.fr>
Message-ID: <179806674526.962175.11853241499714936918@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPUob10JFA2z/vRz8nRnCxeVlt99ezGQDjQnQV8RbSUBJrYBJWNOz6y5DbCUNBkwpwsFwm0cuJ0H0PwkCL8fKZwvadeqTyK0/NjHcH/7Ebb2GsXloJzH
 vdxd9giE1W5Vksc5A/K42rvh/3UxEUp5IVvQg0tyrF0qUT1x9UXYxATyXbxboJFXvoAuNZ5oeJdFXaep9zLnf4e8USmlpRF313WUyfV97nOM28hBjDGVoTTD
 2wN1+FWlsPMSO8aTxMqel9IGsXCIXY5J/yixdxYSDuo=
Subject: Re: [Buildroot] [PATCH 3/5] package/mineclonia: new patckage of
 minetest game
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlja2HDq2wsCgo+ICtNSU5FQ0xPTklBX1ZFUlNJT04gPSAwLjExMS4xCj4gK01JTkVDTE9O
SUFfU09VUkNFID0gJChNSU5FQ0xPTklBX1ZFUlNJT04pLnRhci5nego+ICtNSU5FQ0xPTklBX1NJ
VEUgPSBodHRwczovL2NvZGViZXJnLm9yZy9taW5lY2xvbmlhL21pbmVjbG9uaWEvYXJjaGl2ZQoK
SSB0ZXN0ZWQgdGhpcyBiZWZvcmUgdGhlIEx1YW50aSByZW5hbWUuIEZvciAwLjExMS4xLnRhci5n
eiwKbWluZWNsb25pYS1zb3VyY2UgZXhwZWN0ZWQKYjA5ZDFhZjk0YzM1NzZmYzg5YTEyYzIzZWEy
Y2Q2ZTg0ZDExNGZiMDRhMzg5ZjE3NDZmMTM5OTcyMWNkM2FlNCBhbmQgZ290CmM2ZDZmZWZlMjE4
ZjJhMGQ4YmU3NGU5OTU3Y2EwYjBkMDc3MzcyMjc1ZDFiNjdhZmMxOWQ3YWI0MDRiMDFhNjMuIFBs
ZWFzZQp2ZXJpZnkgdGhlIGFyY2hpdmUgYWdhaW5zdCB0aGUgaW50ZW5kZWQgdXBzdHJlYW0gcmV2
aXNpb24uIENhbiB3ZSBhZGQKdGhlIGZpbmFsIHZlcnNpb24gZGlyZWN0bHkgaGVyZSBhbmQgZHJv
cCB0aGUgaW1tZWRpYXRlIGJ1bXAgaW4gNS81PwoKQmVzdCByZWdhcmRzCkdpdWxpbwpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGlu
ZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
