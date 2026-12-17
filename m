Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D07606A33B
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DLbAREAb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CB74822B3;
	Thu, 17 Dec 2026 17:47:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 768XhSH2ffW2; Thu, 17 Dec 2026 17:47:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 66F298228B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529649;
	b=sk7m+1RjLduz5QwhTtn+jwUJDF1efutOLUbDmX24xsSbrIW/PphQmDP14t6dOdq1s+51
	 mARPanFcMGsI4+8lt1yTqsIwHJeBeplgfpY+yx+qK85NwNmaXEye3D4dtQ849/s+IuvMz
	 LQ/vam/thPOC/8F4LkbLuwTTnbA8pyhMb4m40W2Nd5LeHg9XY0c/RdEZ2ea32ad22YKRr
	 0rHeMUD7X+UlLN4YPdPuWfZwgZcaJVviaVYgEGPOw9Vkb4/YFkJIvtkeZMRLST/45MMKJ
	 LSPwgtlzDZE2TXvrNHm3y44KGB7jG+KMTY061oh76pMk26y1c06gqzhSaoynLCnM0VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2yClo39ClRIPjrFZOUVrOV86TekO22OJ9DEC//lLVhg=;
	b=jHx4ptZbuVcmQbxZYtYF/IpXGY4NmaCHpr5jVY0TyDzZIZGeqhFhNGTVI+/1sZNcU/Mq
	 HEXPpuf8T4nhRu+MDHdzFJis76M/UIIb1sl/pymrQtsQcKolyb6W0d6hWTMBbaBwNPP/X
	 tmzRmY5OM6IhUpUha5yZ03irGw20ZzSuzwxRbWMUTCpAC02OnKuwLCaU0yJgcdXmSITUo
	 H3qEzSd+1/UKnrzIRbEbwMqLXSjRCHZ7Cg3hW8xC87xNhBSnW1KaP5aQRZK+ommiox2R2
	 0c+mwmL5e2ZyCpDvNc9OtQdYzeU75D6vDcVJVUxoJmeUeBTZBQ90gL+8yDhkO2gPM5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529649;
	bh=2yClo39ClRIPjrFZOUVrOV86TekO22OJ9DEC//lLVhg=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DLbAREAbcwmvjeRifX8pzRJRaFipkKzrZcXFcG4NMhgazjuuc3c2Okyl1U0LrS8vT
	 xEH/eGa4tDtkJj+JOR773o64lwFq40pfEp0RrguDKw+/X7OtKDjruZubCzB+dzUCiw
	 sU7rIJ0eVRe0XSSgh5SymhSygf3DvB/kb+Pflbpqw+O2cJiO01dz5ZxGFqsqsUjJRb
	 aK7/7wpSxwxHtz5gsSzfm839IEf5JSB3jhZDkXUP1/v9B2lUvm/u+DLvk1NRpziL2K
	 z3F++m8Kk2Ug5kLuynFtCSK1BUatvcI5BJG/Ar5cBBaxsIXPQtt2JQUmp26cbh4d7K
	 n8jlPszp67gHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66F298228B;
	Thu, 17 Dec 2026 17:47:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7399A111
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 65BF24015E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iLGPkR0Mya9Z for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F04E1400B4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F04E1400B4
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1A242C072B7
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7187A60439;
 Thu, 17 Dec 2026 17:47:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 59585103C125F; Thu, 17 Dec 2026 18:47:18 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-improve_top_makefile_snippet-v2-4-faff3e26391c@bootlin.com>
References: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
In-Reply-To: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 4/5] docs/manual: do not encourage to
 manually tweak .config file
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Alexis_Lothor=C3=A9_via_buildroot?= <buildroot@buildroot.org>
Reply-To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHRvcCBtYWtlZmlsZSBleGFtcGxlIGluIHRoZSBkb2N1bWVudGF0aW9uIHNob3dzIGhvdyB0
byBzaGFyZSB0aGUKRExfRElSIGJldHdlZW4gZGlmZmVyZW50IGJ1aWxkcyAod2hpY2ggaXMgbmlj
ZSksIGJ1dCBpdCBkb2VzIHNvIGJ5CnJld3JpdGluZyB0aGUgZ2VuZXJhdGVkIC5jb25maWcgZmls
ZSB3aXRoIHNvbWUgc2VkIGNvbW1hbmQsIHdoaWxlCm1hbnVhbGx5IHdyaXRpbmcgdGhlIC5jb25m
aWcgZmlsZSBpcyBnZW5lcmFsbHkgZGlzY291cmFnZWQuCgpEcm9wIHRoZSBzZWQgY29tbWFuZCBp
biBmYXZvciBvZiBhbiBlbnZpcm9ubWVudCB2YXJpYWJsZSBhZGRlZCBvbiB0aGUKTUFLRV9CVUlM
RFJPT1QgY29tbWFuZCBsaW5lLgoKU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4
aXMubG90aG9yZUBib290bGluLmNvbT4KLS0tCiBkb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0
b3J5LXN0cnVjdHVyZS5hZG9jIHwgMyArLS0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL21hbnVhbC9jdXN0b21pemUtZGly
ZWN0b3J5LXN0cnVjdHVyZS5hZG9jIGIvZG9jcy9tYW51YWwvY3VzdG9taXplLWRpcmVjdG9yeS1z
dHJ1Y3R1cmUuYWRvYwppbmRleCA0MzExMTRiNTQyMzEuLjc5ZGY2MGNkZmFhYiAxMDA2NDQKLS0t
IGEvZG9jcy9tYW51YWwvY3VzdG9taXplLWRpcmVjdG9yeS1zdHJ1Y3R1cmUuYWRvYworKysgYi9k
b2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5LXN0cnVjdHVyZS5hZG9jCkBAIC0xNDIsOSAr
MTQyLDggQEAgZW5kaWYKIE9VVFBVVF9CQVNFRElSID0gJChUSElTX0VYVEVSTkFMX1BBVEgpL291
dHB1dAogT1VUUFVUX0RJUiA9ICQoT1VUUFVUX0JBU0VESVIpLyQocGF0c3Vic3QgJV9kZWZjb25m
aWcsJSwkQCkKIAotTUFLRV9CVUlMRFJPT1QgPSAkKE1BS0UpIC1DICQoVEhJU19FWFRFUk5BTF9Q
QVRIKS9idWlsZHJvb3QgQlIyX0VYVEVSTkFMPSQoVEhJU19FWFRFUk5BTF9QQVRIKQorTUFLRV9C
VUlMRFJPT1QgPSBCUjJfRExfRElSPSQoQlIyX0RMX0RJUikgJChNQUtFKSAtQyAkKFRISVNfRVhU
RVJOQUxfUEFUSCkvYnVpbGRyb290IEJSMl9FWFRFUk5BTD0kKFRISVNfRVhURVJOQUxfUEFUSCkK
IAogJTogJChUSElTX0VYVEVSTkFMX1BBVEgpL2NvbmZpZ3MvJQogCSQoTUFLRV9CVUlMRFJPT1Qp
IE89JChPVVRQVVRfRElSKSAkQAotCXNlZCAtaSAvXkJSMl9ETF9ESVI9LiovcyUlQlIyX0RMX0RJ
Uj0kKEJSMl9ETF9ESVIpJSAkKE9VVFBVVF9ESVIpLy5jb25maWcKIC0tLS0KCi0tIAoyLjU2LjEK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9v
dCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWls
ZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
