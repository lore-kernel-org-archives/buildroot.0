Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC07E606A680
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ku/JKjk2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8173360F84;
	Thu, 17 Dec 2026 17:47:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IBIJtaZc6idl; Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0E8260F81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529647;
	b=A/4lgMfw+JoL/Mzz+xDJxy7YQjVIXesEJIUdLpO3FfNcNxqaX/ZXSkZMciA87VgHfeZY
	 caOD73VRWGMQ4SrUEk6tK6YvCAXJ5M/7a3eNO29pznR1Vn8i4LpyzuBHNwh0zHeRKm7hi
	 dgi7pFEzHrH9Azu4vEKLS7n81xjvqT+XX1U9KjmEy+ICfEVrKuzpPOzqGiOKgmaRn7S86
	 F3SArI6pjXYdyODnvtfU77XDiJrik17I/FBTT9GcirEaFLVJ2OkYYfuhQroobREKsTkiJ
	 gpjpxQSqHrdi7XbB7z/vdAdf3f53OZJtgqDkImUbtc0gOeQAZ8yInGpEwhzAdYZWgNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=e+QYgdQXLAWMEpk4lbpFtab734gxmvuP1bttMXXKt28=;
	b=fweDJyGWnRNqOc6EZOAR3UhaLi86f3t7hqCJz2H8iUh6ALlu6AUaDVYHsJwsqBwzQih4
	 aO5VIn5ckFUX0RpE82h+vU68M4Mj+BASDkyPR8AQSRI4H3DJd2OwfxUSNJIIIk5QlJBXY
	 3dUPj4ocSgJOCu5llqdKPK1/key+Z7jEPvKdaok+uO2mtSaJt/TqPFEZFc1GngWnyzXYn
	 bMjoeruPTUm2fNF8fgJySHYk7DwJX4LT7tlQ/7TtMx2mVWfq8TjlvL7sTr6LDntkB3m2f
	 /coRjVxh8BKvaHyqPm4g3o8Sjr8Wzv0F1pIuwGkRN/hfbQdhw3oxUQHezmZWs/PZG/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529647;
	bh=e+QYgdQXLAWMEpk4lbpFtab734gxmvuP1bttMXXKt28=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ku/JKjk2DPLkxFfmqJH3EZdrSspxXLaRK2PHNzUsNz+zX4UroWRbjcF0lPfN98Cs5
	 b6/pzSvand9CWt/x1y5ejagi5EeMN1BZfdP3tpUb7L6r9FkQSF0zrHxG7hw4JVQige
	 JFvjHKGYOhbis3AoLZ+ZD0twAB455ZWkw7oleq00dnpTkwcXeZUNwD3oiSw0Yh3T15
	 egpe047Dv3GxbtGtZI5CZqpQSLR14EJ4waDupNsldwEUMmE1+Cnh4D2Grx45mBlrIb
	 q8hvDDj+0DbbToYhxepQcbLm+5s8p0clkW27ZFSw+y9sFhStWlEbIaxiqBDiTKwE3x
	 1LUvlGFKn8nKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0E8260F81;
	Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C4F75E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2ABA60F3E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WxpySdTII2ul for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0065560F60
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0065560F60
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 06F03C072B8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 62E2A60439;
 Thu, 17 Dec 2026 17:47:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 523C9103C1285; Thu, 17 Dec 2026 18:47:19 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-improve_top_makefile_snippet-v2-5-faff3e26391c@bootlin.com>
References: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
In-Reply-To: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 5/5] docs/manual: add a default build target
 example in the top makefile example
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHRvcCBtYWtlZmlsZSBleGFtcGxlIHByb3ZpZGVkIGluIHRoZSBjdXN0b21pemF0aW9uIGlz
b2xhdGlvbiBzZWN0aW9uCmluIHRoZSBkb2N1bWVudGF0aW9uIG9ubHkgaGFuZGxlcyB0aGUgZGVm
Y29uZmlnIGxvYWRpbmcgYnV0IG5vdCB0aGUKYnVpbGQgcGFydC4KCkFkZCBhIHNtYWxsIGdlbmVy
aWMgcnVsZSB0byBoYW5kbGUgdGhpcy4gVGhpcyBiYXNpYyBleGFtcGxlIHJlbGllcyBvbiBhCmZl
dyBhc3N1bXB0aW9ucyB0byBrZWVwIGl0IHNpbXBsZSwgYnV0IHRob3NlIGNhbiBiZSBhZGp1c3Rl
ZCBvbmNlIHVzZXJzCnN0YXJ0IGl0ZXJhdGluZyBvbiBpdDoKLSBlYWNoIHRhcmdldCBoYXMgYSBj
b3JyZXNwb25kaW5nIGRlZmNvbmZpZyBpbiB0aGUgY29uZmlncy8gZGlyZWN0b3J5LAogIHRoZSBk
ZWZjb25maWcgaXMgbmFtZWQgZXhhY3RseSBhZnRlciB0aGUgdGFyZ2V0Ci0gYSBidWlsZCBzdWIt
ZGlyZWN0b3J5IGlzIGNyZWF0ZWQgZm9yIGVhY2ggdGFyZ2V0LgotIGl0IGlzIHVwIHRvIHVzZXJz
IHRvIHVwZGF0ZSB0aGlzIGV4YW1wbGUgdG8gc3VwcG9ydCBtb3JlIHNwZWNpZmljCiAgYnVpbGRy
b290IGNvbW1hbmRzIChtZW51Y29uZmlnLCBzYXZlZGVmY29uZmlnLCA8cGFja2FnZT4tZGlyY2xl
YW4sCiAgZXRjKSwgb3IgdG8gcnVuIHRob3NlIGNvbW1hbmRzIG1hbnVhbGx5IHdpdGggYG1ha2Ug
LUMgb3V0cHV0L215X3RhcmdldAogIDxjb21tYW5kPmAKClRoZSBwcm9wb3NlZCBleGFtcGxlIHJl
bGllcyBvbiBhIGZsYWcgZmlsZSAoLnN0YW1wX2NvbmZpZ3VyZWQpIHRvIGVuc3VyZQp0aGF0IHRo
ZSBvdXRwdXQgZGlyZWN0b3J5IGlzIGNvbmZpZ3VyZWQgYmVmb3JlIHJ1bm5pbmcgdGhlIGJ1aWxk
CihzaW1pbGFybHkgdG8gd2hhdCBidWlsZHJvb3QgaXMgZG9pbmcgaW50ZXJuYWxseSkKCldoaWxl
IGF0IGl0LCBhZGQgYSBnZW5lcmljIGNsZWFuIHRhcmdldCB0aGF0IGNvbXBsZXRlbHkgZHJvcHMg
dGhlIHdob2xlCm91dHB1dCBkaXJlY3RvcnkuCgpTaWduZWQtb2ZmLWJ5OiBBbGV4aXMgTG90aG9y
w6kgPGFsZXhpcy5sb3Rob3JlQGJvb3RsaW4uY29tPgotLS0KIGRvY3MvbWFudWFsL2N1c3RvbWl6
ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MgfCAxOSArKysrKysrKysrKysrKysrLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5LXN0cnVjdHVyZS5hZG9jIGIvZG9jcy9t
YW51YWwvY3VzdG9taXplLWRpcmVjdG9yeS1zdHJ1Y3R1cmUuYWRvYwppbmRleCA3OWRmNjBjZGZh
YWIuLmM1MjVmZjhjMjcxOCAxMDA2NDQKLS0tIGEvZG9jcy9tYW51YWwvY3VzdG9taXplLWRpcmVj
dG9yeS1zdHJ1Y3R1cmUuYWRvYworKysgYi9kb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5
LXN0cnVjdHVyZS5hZG9jCkBAIC0xMzIsNiArMTMyLDkgQEAgdGhlIG91dHB1dCBkaXJlY3Rvcmll
cyBpbiBhIHN0cnVjdHVyZSB1bmRlciArb3V0cHV0LysuCiAtLS0tCiAjIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyOiBHUEwtMi4wCiAKKyMgQXNzdW1lcyB0aGF0IGNvbmZpZ3MvbXlfdGFyZ2V0X2Rl
ZmNvbmZpZyBleGlzdHMsIGFsbG93cyB0byBqdXN0IHR5cGUgIm1ha2UiCisuREVGQVVMVF9HT0FM
IDo9IG15X3RhcmdldAorCiBUSElTX0VYVEVSTkFMX1BBVEggOj0gJChhYnNwYXRoICQoZGlyICQo
bGFzdHdvcmQgJChNQUtFRklMRV9MSVNUKSkpKQogCiAjIFB1dCBkb3dubG9hZHMgaW4gdGhpcyBk
aXJlY3RvcnkgaW5zdGVhZCBvZiBpbiB0aGUgQnVpbGRyb290IGRpcmVjdG9yeQpAQCAtMTQwLDEw
ICsxNDMsMjAgQEAgQlIyX0RMX0RJUiA9ICQoVEhJU19FWFRFUk5BTF9QQVRIKS9kbAogZW5kaWYK
IAogT1VUUFVUX0JBU0VESVIgPSAkKFRISVNfRVhURVJOQUxfUEFUSCkvb3V0cHV0Ci1PVVRQVVRf
RElSID0gJChPVVRQVVRfQkFTRURJUikvJChwYXRzdWJzdCAlX2RlZmNvbmZpZywlLCRAKQogCiBN
QUtFX0JVSUxEUk9PVCA9IEJSMl9ETF9ESVI9JChCUjJfRExfRElSKSAkKE1BS0UpIC1DICQoVEhJ
U19FWFRFUk5BTF9QQVRIKS9idWlsZHJvb3QgQlIyX0VYVEVSTkFMPSQoVEhJU19FWFRFUk5BTF9Q
QVRIKQogCi0lOiAkKFRISVNfRVhURVJOQUxfUEFUSCkvY29uZmlncy8lCi0JJChNQUtFX0JVSUxE
Uk9PVCkgTz0kKE9VVFBVVF9ESVIpICRACitUQVJHRVRTIDo9ICQocGF0c3Vic3QgJV9kZWZjb25m
aWcsJSwkKG5vdGRpciAkKHdpbGRjYXJkICQoVEhJU19FWFRFUk5BTF9QQVRIKS9jb25maWdzLypf
ZGVmY29uZmlnKSkpCisKKy5QSE9OWTogJChUQVJHRVRTKSBjbGVhbgorCiskKE9VVFBVVF9CQVNF
RElSKS8lLy5zdGFtcF9jb25maWd1cmVkOiAkKFRISVNfRVhURVJOQUxfUEFUSCkvY29uZmlncy8l
X2RlZmNvbmZpZworCSQoTUFLRV9CVUlMRFJPT1QpIE89JChPVVRQVVRfQkFTRURJUikvJCovICQq
X2RlZmNvbmZpZworCUB0b3VjaCAkQAorCiskKFRBUkdFVFMpOiAlOiAkKE9VVFBVVF9CQVNFRElS
KS8lLy5zdGFtcF9jb25maWd1cmVkCisJJChNQUtFX0JVSUxEUk9PVCkgTz0kKE9VVFBVVF9CQVNF
RElSKS8kKi8KKworY2xlYW46CisJcm0gLXJmICQoT1VUUFVUX0JBU0VESVIpCiAtLS0tCgotLSAK
Mi41Ni4xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpi
dWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlz
dHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
