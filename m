Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780F3606A329
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h5PudQ3F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E0CD82287;
	Thu, 17 Dec 2026 17:47:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id skLidH39Onhy; Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31AB98227D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529641;
	b=obSBctIPm+igt+FRitt8/JMzEvYB7hjvlCp4H8mHFUFiZIzZuTdguKWSL75LthRJUk24
	 x0FQxMSA8khKgskvt2qGpumI6VBe3iKW0sw1weuQX5uBG4iRFE4lPF+B5rVuIR2OYm2Ae
	 H4mHEhj8wCxFtQdkmwYFQTVM0eXb3o9T4r+D5HJAB6NqPwLRaD1dibN3ZtIkmP9yq/nUF
	 HxmO3THbhmEBISz1414RFbsPsA4TYBKCWytdcMzNepTzCLwmFyyyPf2qC1fp2IYkXDCce
	 b/sgzWPkQo8FW7bY1hNfLtM9epnt9/KPQl+jYeFTy18W+5YRP3d3CGtRIpTCEJWQ3ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4lnPjVdrkyjc4dbXd+FZnrz1t++0CHaB7XAsdjDxGzU=;
	b=o9533e3Yh3mhard6kh7JzharTN0F/QAFigvZS9lxoeIMZjiSWed9qX+oTDdiyjJeCgI6
	 arrFi8CHQVwL9ik4QPtv5FM8nNwV0pdPzTbAbmK2SLSWTjceJsZ7LROND9r+YD6nq3xhO
	 h8BT9zVQSiEf00kwNbQC17VVIKkyYswAIoDKqQ4d1GHJtTLbPhwtJnEp4PYVY+O7bevGW
	 IqO1aPE+rKS+j0RpO/y9Fpv+Mn1ZNzloJCqBzf4CjtaWhRlLjnzuM2YDcnl31VEmkbR4B
	 tQfpxdrWavHECd39rKm7bgNwNZRvlyiH1ehJz15VubI7MFwVW1shW1nyQyMWH9y41lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529641;
	bh=4lnPjVdrkyjc4dbXd+FZnrz1t++0CHaB7XAsdjDxGzU=;
	h=Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=h5PudQ3FxpQ4f9DsrfdIDX2xamCslAvF4W4cvow+fRuHZBp4IvrLyoPJB9M166DYK
	 hl6CGBsmF5OXCYdd/YlUusUdcUWaXSLcEkZvIc5LL1X/MMaJg4ro8dVz4oDHVZh0yF
	 B8P9SqwreEVay12QPfH9WTqWhzmOLVv1tND0oJMWHtw/QHdCpRxBIXUq7Y1Tm9e0k4
	 3JG+rQOuLS/uQ+zKE/5GrgoY3HVn5qN16bZl1UqOr4mvY5QPCLt+YJosSUVktgy2Nj
	 hxOsmxQPYQsdp18pXqXv2hfkwHbFyDWsk+SUw3eten8Tg68Jm8GT53zL9r3Y2r15ZC
	 nH9A+yr45YCWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31AB98227D;
	Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BC6575E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8777341114
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vMKMG_TjBnbe for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E42341113
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E42341113
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id CAD911A1B12;
 Thu, 17 Dec 2026 17:47:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9FA8B60439;
 Thu, 17 Dec 2026 17:47:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DB937103C1126; Thu, 17 Dec 2026 18:47:13 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:05 +0100
Message-Id: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NWw6CMBQFt0L6bU1boAS/3IchBOpVrtJH2tpoC
 Hu34Ab8nJyTmYUE8AiBnIqFeEgY0JoM4lAQNQ3mDhSvmYlgQnLBS4raeZugj9b1enjCDWfog0H
 nINJGiqqWo+S1aElWOJ/3966/dD8Or/EBKm7O7TFhiNZ/9n7i2+/PVOKUUcUGVrUgS9W059HaO
 KM5KqtJt67rF353u3ncAAAA
X-Change-ID: 20261213-improve_top_makefile_snippet-762456b61529
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 0/5] docs: slightly improve the top makefile
 example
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

SGVsbG8sIHRoaXMgaXMgdGhlIHYyIG9mIGEgc21hbGwgc2VyaWVzIGFpbWluZyB0byBpbXByb3Zl
IHRoZQpjdXN0b21pemF0aW9ucyBoYW5kbGluZyBwYXJ0IG9mIHRoZSBkb2N1bWVudGF0aW9uLCB0
byBleHBvc2UgYSBtb3JlCiJyZWFkeS10by1jb3B5LXBhc3RlIiBleGFtcGxlLgoKT3JpZ2luYWwg
Y292ZXI6CgpUaGUgZ29hbCBpcyB0byBpbXByb3ZlIGEgYml0IHRoZSBzdWdnZXN0ZWQgb3JnYW5p
emF0aW9uIHRvIGtlZXAKY3VzdG9taXphdGlvbnMgb3V0IG9mIHRoZSBidWlsZHJvb3QgdHJlZSwg
ZXNwZWNpYWxseSBhcm91bmQgaG93IHRvIHdyaXRlCmEgdG9wIGxldmVsIG1ha2VmaWxlLgotIGZp
cnN0IDQgY29tbWl0cyBmaXggYSBmZXcgaXNzdWVzIHdpdGggdGhlIGV4aXN0aW5nIHNhbXBsZSwg
cG90ZW50aWFsbHkKICBwcmV2ZW50aW5nIGZyb20gdXNpbmcgaXQgZGlyZWN0bHkKLSB0aGUgbGFz
dCBjb21taXQgbWFrZSB0aGUgdG9wIGxldmVsIG1ha2VmaWxlIHNuaXBwZXQgZ28gYSBiaXQgZnVy
dGhlcgogIGFuZCBoYW5kbGUgYSBiYXNpYyBidWlsZCBjb21tYW5kIGFzIHdlbGwKClRoZSBpc3N1
ZXMgZml4ZWQgYnkgdGhlIGZpcnN0IGNvbW1pdHMgaGF2ZSBiZWVuIHJlcHJvZHVjZWQgb24gMjAy
NS4wMi54CgpTaWduZWQtb2ZmLWJ5OiBBbGV4aXMgTG90aG9yw6kgPGFsZXhpcy5sb3Rob3JlQGJv
b3RsaW4uY29tPgotLS0KQ2hhbmdlcyBpbiB2MjoKLSB1cGRhdGUgbWFrZWZpbGUgc2FtcGxlIHRv
IGF1dG8tZGV0ZWN0IHRhcmdldHMKLSB1cGRhdGUgbWFrZWZpbGUgdG8gcmF0aGVyIHVzZSBhIHN0
YW1wIGZpbGUgdG8gY2hlY2sgaWYgdGhlIG91dHB1dCBkaXIKICBpcyBjb25mCi0gTGluayB0byB2
MTogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMjEzLWltcHJvdmVfdG9wX21ha2VmaWxl
X3NuaXBwZXQtdjEtMC1jMGEwNDllNjNjNzlAYm9vdGxpbi5jb20KClRvOiBidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpDYzogVGhvbWFzIFBldGF6em9uaSA8dGhvbWFzLnBldGF6em9uaUBib290bGlu
LmNvbT4KCi0tLQpBbGV4aXMgTG90aG9yw6kgKDUpOgogICAgICBkb2NzL21hbnVhbDogZml4IHNt
YWxsIHR5cG8gaW4gdGhlIHRvcCBtYWtlZmlsZSBleGFtcGxlIGRlc2NyaXB0aW9uCiAgICAgIHBh
Y2thZ2UvZG9jLWFzY2lpZG9jLm1rOiBwcmVzZXJ2ZSB0YWJzIGluIGdlbmVyYXRlZCBkb2MKICAg
ICAgZG9jcy9tYW51YWw6IHN0b3Agc3VnZ2VzdGluZyB0byBkaXNhYmxlIGJ1aWx0aW4gcnVsZXMK
ICAgICAgZG9jcy9tYW51YWw6IGRvIG5vdCBlbmNvdXJhZ2UgdG8gbWFudWFsbHkgdHdlYWsgLmNv
bmZpZyBmaWxlCiAgICAgIGRvY3MvbWFudWFsOiBhZGQgYSBkZWZhdWx0IGJ1aWxkIHRhcmdldCBl
eGFtcGxlIGluIHRoZSB0b3AgbWFrZWZpbGUgZXhhbXBsZQoKIGRvY3MvbWFudWFsL2N1c3RvbWl6
ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MgfCAyNiArKysrKysrKysrKysrKysrKy0tLS0tLS0t
LQogcGFja2FnZS9kb2MtYXNjaWlkb2MubWsgICAgICAgICAgICAgICAgICAgICAgICB8ICA3ICsr
KysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMjQgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkK
LS0tCmJhc2UtY29tbWl0OiA3ZmIxMGNjMzJkNzkwYWRkYmZjNDdmNTJjNzhhYmEzZTNiZmE2MjVk
CmNoYW5nZS1pZDogMjAyNjEyMTMtaW1wcm92ZV90b3BfbWFrZWZpbGVfc25pcHBldC03NjI0NTZi
NjE1MjkKCkJlc3QgcmVnYXJkcywKLS0gIApBbGV4aXMgTG90aG9yw6kgPGFsZXhpcy5sb3Rob3Jl
QGJvb3RsaW4uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRw
czovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
