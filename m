Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9C606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kZzNRvPf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DECD6067B;
	Sun, 13 Dec 2026 14:52:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xHrjpIBk3OS; Sun, 13 Dec 2026 14:52:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0C9360622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173543;
	b=PMwjJyN9r2BTuF3jAQhIklSBWwo+6E/LyXrqxVDEvOhP0wqPpk30Buc26oH2XRjP7P04
	 by7DSIz7GTun0li117yzY2ohHi3e4JWU7duBfhTGDCL1g0iN37FfyOwlY+0gNMUwFuhBK
	 NOLuaFOMRRhhoc3b7HW8dtY8k61qKuDJQ8tfM5z7UZoVYXTSPH4ccbOWcjl8lpwMPNNnh
	 EnfUiQpm9o9CYbOZZkiik5mOr9NknWsoecDxGE5YZtmd6022TKQoRaVJD5bU/6xB2J9D6
	 btWMv28IG7v50+G3hBdQlW85T3aTQQpzdfmtYt9VQolHu8JL/FkOSLYwmx4xcxKNdGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173543;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2yClo39ClRIPjrFZOUVrOV86TekO22OJ9DEC//lLVhg=;
	b=WkrkMhF6CQj0eH1OmQRBtq63fUAT77UQb97onNSsqciq8sULr/EDlcNt5gdEzIZCV1M3
	 kcNGaXGwaljOAK50h2jfCnGFf6KZB3qpemlu1YXGeUHtO9NOef1unvgWoucWgKrIWvVJO
	 ZpXiAFZVbcrTY45nG/5q/PV3f9VSvDW+fJ3Uwl+b+jvkZsgbjuqcq8c1FDpa2+WU6GHiQ
	 MRHlzWpKHAqs7NrrQRhHNM0hz4/ZbsV8R7iIXaL2vX4DHwikZh9xFxqFfNt3IFmk4w35j
	 oo18ORXJWSW5jIEVoEH1wUd1/oLXSL0/VlNEeFat60CQZ8hoiAYKlSQAXucA+4+9ogQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173543;
	bh=2yClo39ClRIPjrFZOUVrOV86TekO22OJ9DEC//lLVhg=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kZzNRvPfaGj8FX0gNkWTfOHrbTbQbhWqo5HMjf+syOhD6sggSQ3sCwZRd+UhhMo1i
	 Xndg3dl5jRJ/x6ncQmBMYb5YJI1mv+Ff9hdRLotn3sajtEv7T2v4Ck6DuQKv1Py7Qk
	 9z7M/qV4t1lOAEoCFFf4l3KyzlULTE9b2MR4nE/f1eIRPzgsKLWFrfKW0xiDpFrphO
	 CSQwyDzHyoySf361SZpu9H+RG9DXOz9CW8Ey3p7XHT37JCqiEIzR9xULqW9I/D/z24
	 PthxTP799iyeJ+cj0QaqRPs0xcGWMnzrmmQ+lHqpbBn+V549ZxwlSvkoKbELl51IMU
	 LOYElpDjmguCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0C9360622;
	Sun, 13 Dec 2026 14:52:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AAA0364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8CB2B6060B
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBmcfTiTnu70 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D233060618
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D233060618
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 87040C0A2A7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AD69760887;
 Sun, 13 Dec 2026 14:52:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DCBA611ED062F; Sun, 13 Dec 2026 15:52:14 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-improve_top_makefile_snippet-v1-4-c0a049e63c79@bootlin.com>
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 4/5] docs/manual: do not encourage to manually
 tweak .config file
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
