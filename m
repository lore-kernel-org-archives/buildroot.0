Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED7C606A32D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EUMPmGau
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D76C760F3E;
	Thu, 17 Dec 2026 17:47:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gWNCF5-efSD6; Thu, 17 Dec 2026 17:47:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B93B760F56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529643;
	b=MA4dxdw25j4Yj/DIh/BofrgP7FzE243CojNukzr3EmzrmIOwC/hIefCi6y3Z7zDiBIT8
	 WxdP5Amqtu2fCjHPSPr+yOeG39nOkLlFrjPzMmzo9p33svyKof91oGmBZEJZvtdYRvrFf
	 KqGB+VDBSREOMeBbPaHVsHxmWzhc3ZjLV+eMugtiAS49GAFY9PH6rExpuT5ISo4/CsMNt
	 boV/FFwrXDoV1yJnc7ebOZbUoJpDQDPOcZ2JWHIuRK+AvpMZ9+AqrOU/f8aKq70hGxORD
	 Bjk9CdT5WHAVKvvo8fMF1xnA4VDAd47K+e16DYEveWpl2umv2JaLNnl+cck+3/KbIYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529643;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=e7LFR/kLuVFBphCpsXxIfOhaZ3HTxktxnVJRvecVEwY=;
	b=hm3dcCi5NVVE5zvEHhdAtj8OpR5mnTszp8YUZFIblLXylPWICcz5GTDsBpUQQgGHTJX7
	 O1v0wPkwd5IxE2Z40WqUdcuIUQKAwdhIrBgfA7vhvPAuIlfQLFVg/7d5kcn7w+VDEoaPQ
	 e7Eh2k3jxaHpASqX9e0XN2hFULTlXR1Xso/vw+vmvMRjujF6VLP9U2vnie0MjnCOvneqL
	 e7kQCrbM6y37kIMDkNh85EACgwHOSePfoL47zZJVLDQLWf+09gYxS3y+ZdkWGdi7AeZCZ
	 e+wd+YgfrVpwMtGhINv+x+FLIY4nxozMaqN0DYIj/Pw6uaNqjoEW9miiJqIw1pki+ow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529643;
	bh=e7LFR/kLuVFBphCpsXxIfOhaZ3HTxktxnVJRvecVEwY=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EUMPmGauxj/jy4sDMd9EmFUTd+btGHjQiyQcs7fjweZ5m9l2EQ57c4NWtiZjxOfjL
	 9xcidySwSzIqw5BIk1P2wMrwo8kZDInKD9JaxLQ5xLJJiOPILwyfnobGnVLWemAjWX
	 aNUdNSmowtEz5TbHH0Q0ldS240nKyJ7trlGjA8+OOC23kZeSOfYd1iCk1/YAyiFwHT
	 R7iFzjt7xm3dMs+Hu3rVJdyqRTsryxKVSHuW74XXrSr7gSJZHrXCRAER/Wh+ffc0LK
	 KRXMIZpM/wuOUdJAlTxRk0weifwlHVZf66U/o1l6B+pNcPDLuEC8lxJIHR72rC6R9o
	 bv9nkCrpigW4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B93B760F56;
	Thu, 17 Dec 2026 17:47:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A36275E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0EC7582287
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WMQLrc2RaQ3D for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E022D82273
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E022D82273
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B77A21A1B15
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8809D60439;
 Thu, 17 Dec 2026 17:47:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 65345103C1F48; Thu, 17 Dec 2026 18:47:17 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-improve_top_makefile_snippet-v2-3-faff3e26391c@bootlin.com>
References: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
In-Reply-To: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 3/5] docs/manual: stop suggesting to disable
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
