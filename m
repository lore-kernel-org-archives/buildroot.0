Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B885606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FcFVOGtj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4EAE4067D;
	Sun, 13 Dec 2026 14:52:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EjLHuFXThqEd; Sun, 13 Dec 2026 14:52:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E107440619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173548;
	b=MrAizFC1Nfr8ZXXE7FpCXqECbInjrbJ0EqMoN/b5ctN5/kIG5syug/UwbOsqGs6YBcKJ
	 YoYLrvgoG4loH0d78/wkpmSuikx8MRVFr8oD3/gWPFzWuA8WpeIC4CHoFqiQEbyjYOe9G
	 LR4wB3C8aiPALmgQhIuv0lVbAHrIe92cuDGtN/WeblsFFNvcIU1pmCGaCNiQO2BHXxd/0
	 VjuXggTsZhAiJQ2DRNuqAlcT1GJG3ykGjRP12zh0daJDNXey6fphRq5+T8UTFFuispFQ0
	 TBoE4w8QxXBd/WTNXfGxVdLYBtAVPoEyUmie84+tCPSsXUP98rD+2vvmhuUu4FomsdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=e7LFR/kLuVFBphCpsXxIfOhaZ3HTxktxnVJRvecVEwY=;
	b=cOEoxz6HhL6AnhfOebJVkn9IL4DDXaKaaYowtW8Ye3BsxRHoF6WGbwxCgVT2lvGKsdHd
	 83e8wmovNt+j3jKzLEpvfmUcUmai2m/I79pkFqwpWyRkGRkoahxlGaiaC9lrUAeDaQ4wg
	 9iyVHIywANYzOMnArzpibXKhe5GsCuTtTkCOi7XPe0ri+aQfg9/g9UF9D72Ok0xbV5vHI
	 7phJpw7fHQ19/d/gxREhtWe7yVhvTRI6ATA1zS3ry+cTXdN+rXQmygx1Z+xC7buoJjMT7
	 +XQMOkHzBxz4h+1xdlUVfZ/+es5YieSqWa+Rd37T4RtEz/CQ9G+EnuShrpJCd5De7BQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173548;
	bh=e7LFR/kLuVFBphCpsXxIfOhaZ3HTxktxnVJRvecVEwY=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FcFVOGtjOsSeHJ1ZnhnEchAjwLsmE3rcqvauYrT7PqlKp1SimF1lxpzGHrlpWGsY0
	 7NYmc+uEh6ebcaauYL53AlQswr1gUyyKATeIcd/l0Wazm5hduimoLBzqnuhJyXxQpQ
	 mGCCjehiqreoDAhUBX6baoUA4gRnaXXLCG4/AyhlAJ5LQJ7KLSE9QQqEDCjCb5g5Ki
	 B9nTSqA9Z+hTrlAzdvyTcKodYWB2yEgmMHjBuHjv1kv7HoHlEdr6eHF2mtUvG52Msq
	 ihRiYl1WrnDG+1y8SwtdNCPvwdE6A0dPfpQrjRwQy9FBetxxeXUMm4NiCztbBioPCJ
	 ttAVf2p2TagNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E107440619;
	Sun, 13 Dec 2026 14:52:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 132F5364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10B8D405BF
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zNAv8jXySvzi for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 952BB405C9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 952BB405C9
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2D6E14E419A0;
 Sun, 13 Dec 2026 14:52:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F1A7860887;
 Sun, 13 Dec 2026 14:52:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 49DED11ED0619; Sun, 13 Dec 2026 15:52:14 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-improve_top_makefile_snippet-v1-3-c0a049e63c79@bootlin.com>
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 3/5] docs/manual: stop suggesting to disable
 builtin rules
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

VGhlIGRvY3VtZW50YXRpb24gcHJvdmlkZXMgYSB0b3AgbWFrZWZpbGUgZXhhbXBsZSB0byBlYXNl
IHRoZSBzZXBhcmF0aW9uCmJldHdlZW4gYnVpbGRyb290IGFuZCBjdXN0b21pemF0aW9ucy4gVGhp
cyBtYWtlZmlsZSBjdXJyZW50bHkgb25seQpoYW5kbGVzIHRoZSBkZWZjb25maWcgbG9hZGluZyBw
YXJ0LiBXaGVuIHRyeWluZyB0byBpdGVyYXRlIG9uIHRoaXMKbWFrZWZpbGUgZXhhbXBsZSB0byBh
bHNvIGhhbmRsZSB0aGUgYnVpbGQsIHVzZXJzIGNhbiBmYWNlIGJ1aWxkIGZhaWx1cmVzCnRoYXQg
ZG8gbm90IGFwcGVhciB3aGVuIGlzc3VpbmcgYG1ha2UgLUMgPG91dHB1dF9kaXI+YCBvciBldmVu
CnBlcmZvcm1pbmcgaW4tdHJlZSBidWlsZHMsIHN1Y2ggYXMgdGhpcyBvbmUgZm9yIGhvc3QtcHl0
aG9uMzoKCiAgL3Vzci9iaW4vbGQ6IGNhbm5vdCBmaW5kIFByb2dyYW1zL19mcmVlemVfbW9kdWxl
Lm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkKICAvdXNyL2Jpbi9sZDogY2Fubm90IGZpbmQg
TW9kdWxlcy9nZXRwYXRoX25vb3AubzogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQogIC91c3Iv
YmluL2xkOiBjYW5ub3QgZmluZCBQYXJzZXIvdG9rZW4ubzogTm8gc3VjaCBmaWxlIG9yIGRpcmVj
dG9yeQogIC91c3IvYmluL2xkOiBjYW5ub3QgZmluZCBQYXJzZXIvcGVnZW4ubzogTm8gc3VjaCBm
aWxlIG9yIGRpcmVjdG9yeQogIC91c3IvYmluL2xkOiBjYW5ub3QgZmluZCBQYXJzZXIvcGVnZW5f
ZXJyb3JzLm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkKICAvdXNyL2Jpbi9sZDogY2Fubm90
IGZpbmQgUGFyc2VyL2FjdGlvbl9oZWxwZXJzLm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkK
ICAvdXNyL2Jpbi9sZDogY2Fubm90IGZpbmQgUGFyc2VyL3BhcnNlci5vOiBObyBzdWNoIGZpbGUg
b3IgZGlyZWN0b3J5CiAgL3Vzci9iaW4vbGQ6IGNhbm5vdCBmaW5kIFBhcnNlci9zdHJpbmdfcGFy
c2VyLm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkKICAvdXNyL2Jpbi9sZDogY2Fubm90IGZp
bmQgUGFyc2VyL3BlZ19hcGkubzogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQogIC91c3IvYmlu
L2xkOiBjYW5ub3QgZmluZCBQYXJzZXIvbXlyZWFkbGluZS5vOiBObyBzdWNoIGZpbGUgb3IgZGly
ZWN0b3J5CiAgL3Vzci9iaW4vbGQ6IGNhbm5vdCBmaW5kIFBhcnNlci90b2tlbml6ZXIubzogTm8g
c3VjaCBmaWxlIG9yIGRpcmVjdG9yeQogIC91c3IvYmluL2xkOiBjYW5ub3QgZmluZCBPYmplY3Rz
L2Fic3RyYWN0Lm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkKICAvdXNyL2Jpbi9sZDogY2Fu
bm90IGZpbmQgT2JqZWN0cy9ib29sb2JqZWN0Lm86IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkK
ICAvdXNyL2Jpbi9sZDogY2Fubm90IGZpbmQgT2JqZWN0cy9ieXRlc19tZXRob2RzLm86IE5vIHN1
Y2ggZmlsZSBvciBkaXJlY3RvcnkKICAvdXNyL2Jpbi9sZDogY2Fubm90IGZpbmQgT2JqZWN0cy9i
eXRlYXJyYXlvYmplY3QubzogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQogIFsuLi5dCgpob3N0
LXB5dGhvbjMgcmVsaWVzIG9uIGJ1aWx0aW4gcnVsZXMgdG8gYnVpbGQgYSBjZXJ0YWluIG51bWJl
ciBvZgpvYmplY3RzLCBhcyB2aXNpYmxlIGluIE1ha2VmaWxlLnByZS5pbiBpbiBjcHl0aG9uLCBv
ciBpbiB0aGUgZ2VuZXJhdGVkCk1ha2VmaWxlIGluIHRoZSBidWlsZCBkaXJlY3Rvcnk6CgogIC5j
Lm86CgkkKENDKSAtYyAkKFBZX0NPUkVfQ0ZMQUdTKSAtbyAkQCAkPAoKV2hlbiB1c2luZyB0aGUg
bWFrZWZpbGUgZXhhbXBsZSBtZW50aW9uZWQgYWJvdmUsIHdlIGV4cGxpY2l0bHkgZGlzYWJsZQpi
dWlsdGluLXJ1bGVzLiBBcyB0aGUgTWFrZWZpbGUgdGhlbiBjYWxscyBtYWtlIGluIHRoZSBidWls
ZHJvb3Qgb3V0cHV0CmRpcmVjdG9yeSwgdGhpcyBiZWhhdmlvciBpcyBwcm9wYWdhdGVkIHRvIHVu
ZGVybHlpbmcgbWFrZWZpbGVzLgoKSSBmYWlsZWQgdG8gZmluZCBpbiB0aGUgZ2l0IGhpc3Rvcnkg
b3Igb24gbG9yZSB3aGljaCAic3VwcmlzZXMiIHRoaXMKc3BlY2lmaWMgZGlzYWJsaW5nIHdhcyBl
eHBlY3RpbmcgdG8gcHJldmVudCAoYW5kIG15IG1ha2VmaWxlIHNraWxscyBtYXkKbm90IGJlIHN0
cm9uZyBlbm91Z2gpLCBidXQgdGhpcyBkZWZpbml0ZWx5IGJyaW5ncyBzb21lLCBhcyBzb21lIHBh
Y2thZ2VzCnN0aWxsIGRlcGVuZCBvbiB0aG9zZSBidWlsdGluIHJ1bGVzLiBEcm9wIHRoZSBidWls
dGluIHJ1bGVzIGRpc2FibGluZyB0bwphbGxvdyBidWlsZGluZyB0aG9zZSBwYWNrYWdlcy4KClNp
Z25lZC1vZmYtYnk6IEFsZXhpcyBMb3Rob3LDqSA8YWxleGlzLmxvdGhvcmVAYm9vdGxpbi5jb20+
Ci0tLQpJJ3ZlIGFjdHVhbGx5IGJlZW4gYml0dGVuIHR3aWNlIGJ5IHRoaXMgLS1uby1idWlsdGlu
LXJ1bGVzIG9uIHR3bwpkaWZmZXJlbnQgcHJvamVjdHMsIGFuZCB0aGUgZXJyb3Igd2FzIHF1aXRl
IG9ic2N1ciBlYWNoIHRpbWUuCgpSZXByb2R1Y2VkIHdpdGggMjAyNS4wMi54LgotLS0KIGRvY3Mv
bWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MgfCA0IC0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvY3MvbWFudWFsL2N1c3Rv
bWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MgYi9kb2NzL21hbnVhbC9jdXN0b21pemUtZGly
ZWN0b3J5LXN0cnVjdHVyZS5hZG9jCmluZGV4IGVmYzNjNGQ4NDJkNS4uNDMxMTE0YjU0MjMxIDEw
MDY0NAotLS0gYS9kb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5LXN0cnVjdHVyZS5hZG9j
CisrKyBiL2RvY3MvbWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MKQEAg
LTEzMiwxMCArMTMyLDYgQEAgdGhlIG91dHB1dCBkaXJlY3RvcmllcyBpbiBhIHN0cnVjdHVyZSB1
bmRlciArb3V0cHV0LysuCiAtLS0tCiAjIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4w
CiAKLSMgQXZvaWQgc3VycHJpc2VzIGJ5IGRpc2FibGluZyBkZWZhdWx0IHJ1bGVzCi1NQUtFRkxB
R1MgKz0gLS1uby1idWlsdGluLXJ1bGVzCi0uU1VGRklYRVM6Ci0KIFRISVNfRVhURVJOQUxfUEFU
SCA6PSAkKGFic3BhdGggJChkaXIgJChsYXN0d29yZCAkKE1BS0VGSUxFX0xJU1QpKSkpCiAKICMg
UHV0IGRvd25sb2FkcyBpbiB0aGlzIGRpcmVjdG9yeSBpbnN0ZWFkIG9mIGluIHRoZSBCdWlsZHJv
b3QgZGlyZWN0b3J5CgotLSAKMi41Ni4xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJv
b3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxk
cm9vdAo=
