Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E03606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fxcTsaT5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OIsovWje
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E4ED405ED;
	Sat, 26 Dec 2026 15:46:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehu_mS7hGoEb; Sat, 26 Dec 2026 15:46:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 407FE4057E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299960;
	b=B+7ucVIyOzkeipVGCZ/g2jjxwCOxmixqpbRNXx9BTIm0n/Cpzg5y8AEoFnDQ2o3YAIvK
	 jKS7XqEs9F2+I4HKy9vt5vLrqu3Pof2UiyD9km+oY0AaA7MfvgXyA+ke+PDudAg47udde
	 TspbwHg+CtHx6NCc6/WkrCD4TuYX9A4mESzTHZu4c8PZ26gjw6Sqa334ohTcCrruhaNBH
	 AZPvNcv1rwU0DyBzQY1Zy1lmfYh3PdkYvFq5LkCLQ/BOCFVpe83O9YKz95SdYONOsLsRW
	 PDsy4n4OpAgpiYgToc9gkabFJJZrjweBqPRYStqgsIDXwd5IIr1lYSRNG+agNprfbpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299960;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XQ6UsVQnJz2CeFICF7LrhA50MWwqPjkq43faYY7NnQ0=;
	b=Hn6jEsEoN24KrOgbnFsHmgP+1N5aZ2imujqf+xjr6gAnCQ32wd1Q4HKl5JzgSR4cpjN4
	 rYIF2gujPwOrW+TfcClURlI32RcJoTEvZxKxyVE6fo2XVu8kd1yg1IGyY+2DDJo5m/kVK
	 mvz6J3M/pWFmdpkE/V3OtnR0s1Zun+ABQcQtVmd7/8znJBMI0FJcdkrRQtDIImBoqxbPu
	 O/qX7cbyGpPehZHDjUXWD/F0kbLKvri9gq+pT57En6t4ic7wZHoERvFFLFhspBkEGfl0e
	 k2T7+RC/WWKfvfugmvjgBLm2GCUzfYpNhZAVvebdUJg58RBliwQ1uGGrR7nLJ1xdwMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299960;
	bh=XQ6UsVQnJz2CeFICF7LrhA50MWwqPjkq43faYY7NnQ0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fxcTsaT5BNnhlOQcBm8aXOdvAB1++chIVIS/MgvukJR4B9VbQC3YyuyrZ5RPN47g4
	 3avKEfJJs8mePfDIyUjhMQm0i6lZnXiU6atqA9YqOzEAV+DcTE8Xh4gFAireqAIaeG
	 CYQgbLGIMPhPeygqiltqjtKqdj7mpht6IUzkrAfczTAfvk1SeYPgIPnHiq6uYN/YdY
	 M06S31ThClmLPaKl8t+W+lIV6NjoDLXDsF6SzJqOtD9nxQtPCTs3rwgrC1XS1YzRTL
	 YV4d1myxKoxAEPE93yHglKGeXwwEGjnQiZeznqoZYtAS4G3WDFPG/G9ON58whTcENA
	 gxu9Y/ypVImuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 407FE4057E;
	Sat, 26 Dec 2026 15:46:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AEEA75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 20B81400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gnaTRDWCYYDH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 406BE40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OIsovWje
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 406BE40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxxx8D2Fct6mhTxzxIZyU; Sat, 26 Dec 2026 16:45:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299955; bh=XufAsLd1xk8sAUT9VT95G0xAteHR0afSrVCBA6xFKiA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OIsovWjePZXZSum+k1B0CYE59KF82CGKTM4PwkqN/CTQZ26JkMvNwn38VWGh608ri
 mcSRNO1RLhlCTQp+drkilP21qRNeufDe9fcTYTfnPeuYE5Fp6/2/Mf2TviHf+t2j0B
 c5gMAPtCpMJpaSU4zedUjZCcer4vLHuTN4Ow/PWGkQ9Rr0tWUzjWKViCYF6CyMrpHi
 fv/r2Zq8LapnqCKw9wwbbQRfenW75PgdzWUHu9S2Z6LMbIi8E5yWeR8deQQEMtI1Gv
 TPjjdQrjeUdnCPlF6/QLUQOe7h+wd/muOA7gsN0gtvD6Fc6kwedZpeJoolmJhcZDMZ
 eZ6eh3TAmHXdQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: sebastien.szymanski@armadeus.com
Cc: buildroot@buildroot.org, bisson.gary@gmail.com, tuzakli.refik@gmail.com,
 arnout@rnout.be
In-Reply-To: <20261117-imx-fix-ddr-choices-v1-2-609ff9c3afd2@armadeus.com>
References: <20261117-imx-fix-ddr-choices-v1-0-609ff9c3afd2@armadeus.com>
 <20261117-imx-fix-ddr-choices-v1-2-609ff9c3afd2@armadeus.com>
Date: Sat, 26 Dec 2026 16:45:55 +0100
Message-ID: <179829995583.3125045.1764954667012580687@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI0K179nUlSETGOCKnvBSnw95Pu6Rs6XttIBSfUy/E28PqxnWbb3Hq5z3zn+NMILWUI0j7EIpG6uw+tu/7b44bMEv+PGxIUcVj766DQW7KKMgq24izVE
 34PD1WFlA5Sz0UH3VA8ZSAeEIfdHaKFxBAOpkqumBL5pc6x+oidXLyRd5aJZCFKLOutCsTWAYe16H+0pcCedJezxrYqeDj8rywP31NzxecUN/8Mfq2H1M7T2
 ZvaGWyjjLf1SKhT/KpwpNl2Sop1ignYaAKPCfqq7VQC+WOEAgTEG68+4u0WmAiAAsFXjxP4uvAPY3h62BKHiYvdfHvrk54dMnYZOw0W6VDJc9O17JVZ7IrR0
 Wa3VQxKPSFvUy+pJJFBp66sKEF6DnQ==
Subject: Re: [Buildroot] [PATCH 2/2] package/freescale-imx: suggest LPPDR4X
 DDR binaries only for i.MX95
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

SGkgU8OpYmFzdGllbiwKCj4gKwlkZXBlbmRzIG9uIEJSMl9QQUNLQUdFX0ZJUk1XQVJFX0lNWF9O
RUVEU19ERFJfRldfSU1YOTUKCkkgdHJpZWQgTFBERFI0WCBvbiBpLk1YOE1NLCA4TVAsIDkzIGFu
ZCA5NS4gT25seSB0aGUgOTUga2VwdCBpdC4gSSBhbHNvCnRyaWVkIEREUjMgb24gdGhlIDk1IGFu
ZCBnb3QgTFBERFI0WC4gVGhlcmUncyBhIHNtYWxsIHR5cG8gaW4gdGhlCnN1YmplY3QuIEknZCB1
c2UgdGhpcyB3aGVuIGFwcGx5aW5nIGl0LgoKICBwYWNrYWdlL2ZyZWVzY2FsZS1pbXg6IG9mZmVy
IExQRERSNFggb25seSBvbiBpLk1YOTUKClRoYW5rcywKR2l1bGlvCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVp
bGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290Cg==
