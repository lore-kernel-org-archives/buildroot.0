Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DCC606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dw17Nrh/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C171680883;
	Sun, 27 Dec 2026 16:18:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qiMhV1wgT7NV; Sun, 27 Dec 2026 16:18:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 466368084D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798388329;
	b=GN2XNaFm8R6VFpZ/lwqJ7wmXwZUnzczn3Jq+F/i8B6fkg97/G0K20PlOsmA/RUKoTuKp
	 /tq2BvM08QCtwp+I8s0c/5W8Zhui1HHMZzNMSVCqhZ/qKGv9rTZwBq4BFLRSab1JN2pB+
	 gnkIA1G7YBXru4dyuqNbK62e6ssLhFC5O2Za3lnfHXHXamUGJtTXXZIhv19Sul5OUyyK6
	 tNWmDwW/OhMxGaO2l3H09HjZT06KN5BC5HtEv1a0QILP2wajEgXNsd7EbLQKUwBDm7bOB
	 oaHSZ0YDkg5FPptyHpUDT3EB0Pp9EpnyJpWI3eYUs0iB1u4pi5LNKjKAwa+SiUZ/B7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3+9utkoC4+PeqR3Ojxy6EcG8WGzNBr74C036mEGWATE=;
	b=HTRLH//a13/rt9xQeX0yWEx96vvRh/ANzuIBwS5H8e70BJ1XiYf9mIDzCNBC8fRnM55H
	 RePxncX9Bmb8XbgyKKD5hg7JT8Gs2r8gL6dZGHUeSmxeyItEoA39dQPjvi6pCxUE9vIY8
	 WofTQQLYHaq7QO8hQo5RYCdhyNrZ81WIm6edwl1uHpODPTFgSowe7748HL3XIl7m2QD6U
	 EapsgPGeWmOJTA/dqHKxgU0EbP2A4u/8pfWg/GJf7dIBdd5OrkDd5h17BH+SpYnCrucW/
	 FkhATbNVoEzKb5yqQUWRZLCXFz48lLQwtRXCVsljUrnq/gD9oOkSq+5Vps5SK0gMi2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798388329;
	bh=3+9utkoC4+PeqR3Ojxy6EcG8WGzNBr74C036mEGWATE=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=dw17Nrh/lFMdL9IzrgX4DHceRHAFNnHp/D3k65fxocKyU/Rg8Qb63+kxAP3WooLnf
	 TXC+0JKFMWX433/PkzgRwWu9LN4cqb01BdvguVmXrw7/TcDgss3JTKlAr0slwEmrGQ
	 jiYNyoe1ISs49EI3w0aHSVVE81XSmuBpsn7x42TNVN6kRaMfa6ESaDPhrzg/IYBZAv
	 YeBxjJ5ZYLaleLEB0YObt8UDT4OZKetwa3VfAJ9CPcd7P3S55LvDA5kKsssc3FayM6
	 e2XUuwOU37xZlXfUFcIVQayZTi1emkIpmuFIL5tpG5+Uq+89ar7HvZ7zO5/bLkofTz
	 c6MgeGDAIqe2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 466368084D;
	Sun, 27 Dec 2026 16:18:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D522D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:18:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4F52B404FF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LAmaE2W8Vq35 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:18:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D415540497
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D415540497
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:18:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4220B1A1C67
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:18:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0FB59608B6;
 Sun, 27 Dec 2026 16:18:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A087E11550051; Sun, 27 Dec 2026 17:18:39 +0100 (CET)
Date: Sun, 27 Dec 2026 17:18:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261227-dropbear_build_failure-v1-1-f659ea83d918@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvIoNXcf2K0MktXHLEJV0HYL47
 6vb43HcbZBYhRPcqg2UP5JkngrYUwX9k6YHG4mFARv0FvFios5LYNIuZBljN5CMWdmwd+7Kzno
 kghIvyoOsv/H9iM91g/UK7V+lHF7cv48x7PsXUnsTuIUAAAA=
X-Change-ID: 20261227-dropbear_build_failure-e6449e4162aa
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2025.02.x] package/dropbear: drop custom patch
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
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ZHJvcGJlYXIgYnVpbGQgY3VycmVudGx5IGZhaWxzIG9uIHRoZSBmb2xsb3dpbmcgZXJyb3Igb24g
YnJhbmNoCjIwMjUuMDIueDoKCiAgc3JjL3NjcC5jOjExMzoxMzogZXJyb3I6IHN0YXRpYyBkZWNs
YXJhdGlvbiBvZiDigJhjbGVhbnRleHTigJkgZm9sbG93cyBub24tc3RhdGljIGRlY2xhcmF0aW9u
CiAgICAxMTMgfCBzdGF0aWMgdm9pZCBjbGVhbnRleHQoY2hhciogZGlydHl0ZXh0LCBpbnQgYWxs
b3dfd2hpdGVzcGFjZSkgewogICAgICAgIHwgICAgICAgICAgICAgXn5+fn5+fn5+CiAgSW4gZmls
ZSBpbmNsdWRlZCBmcm9tIHNyYy9zY3AuYzo4NDoKICBzcmMvZGJ1dGlsLmg6ODA6Njogbm90ZTog
cHJldmlvdXMgZGVjbGFyYXRpb24gb2Yg4oCYY2xlYW50ZXh04oCZIHdpdGggdHlwZSDigJh2b2lk
KGNoYXIgKiwgaW50KeKAmQogICAgIDgwIHwgdm9pZCBjbGVhbnRleHQoY2hhciogZGlydHl0ZXh0
LCBpbnQgYWxsb3dfd2hpdGVzcGFjZSk7CiAgICAgICAgfCAgICAgIF5+fn5+fn5+fgogIG1ha2Vb
Ml06ICoqKiBbTWFrZWZpbGU6MTYyOiBvYmovc2NwLm9dIEVycm9yIDEKICBtYWtlWzFdOiAqKiog
W3BhY2thZ2UvcGtnLWdlbmVyaWMubWs6MjczOiAvaG9tZS9hbGV4aXMvc3JjL2J1aWxkcm9vdC9k
cm9wYmVhci9idWlsZC9kcm9wYmVhci0yMDI2Ljk1Ly5zdGFtcF9idWlsdF0gRXJyb3IgMgogIG1h
a2U6ICoqKiBbTWFrZWZpbGU6ODM6IF9hbGxdIEVycm9yIDIKClRoZSBidWlsZCBmYWlsdXJlIGNh
biBiZSByZXByb2R1Y2VkIHdpdGggdGhlIGZvbGxvd2luZyBkZWZjb25maWc6CgogIEJSMl9hYXJj
aDY0PXkKICBCUjJfVE9PTENIQUlOX0VYVEVSTkFMPXkKICBCUjJfUEFDS0FHRV9EUk9QQkVBUj15
CgpUaGUgZXJyb3IgaXMgZHVlIHRvIGNsZWFudGV4dCBiZWluZyBib3RoIGRlY2xhcmVkIGluIHRo
ZSBkYnV0aWxzIGhlYWRlcgood2l0aG91dCBzdGF0aWMpIEFORCBiZWluZyBpbXBsZW1lbnRlZCBp
biB2YXJpb3VzIHBsYWNlcyBhcyBhIHN0YXRpYwpmdW5jdGlvbiwgZXNwZWNpYWxseSBpbiBzY3Au
YyB3aGljaCBpbmNsdWRlcyBkYnV0aWxzLmguIFRoZSBpc3N1ZSBpcyBub3QKcmVwcm9kdWNpYmxl
IHdpdGggdGhlIHVwc3RyZWFtIHByb2plY3QgdGhvdWdoOiB0aGlzIGluY2x1ZGUgaXMgb25seQpw
cmVzZW50IGluIGJ1aWxkcm9vdCBkdWUgdG8gdGhlIGN1c3RvbSBwYXRjaCBicm91Z2h0IGJ5IGNv
bW1pdAo4OWQ2MDYyMGU0MTMgKCJwYWNrYWdlL2Ryb3BiZWFyOiBzZWN1cml0eSBidW1wIHZlcnNp
b24gdG8gMjAyNi45MyIpLiBUaGUKY3VzdG9tIHBhdGNoIGlzIGFscmVhZHkgZHJvcHBlZCBvbiBt
YXN0ZXIgYnkgY29tbWl0IDhjZGE1NWIyMjM3MQooInBhY2thZ2UvZHJvcGJlYXI6IGJ1bXAgdmVy
c2lvbiB0byAyMDI2Ljk0IiksIGJ1dCBpdCBoYXMgbm90IGJlZW4KYmFja3BvcnRlZCB0byAyMDI1
LjAyLnggKGRyb3BiZWFyIGhhcyBiZWVuIGJ1bXBlZCBkaXJlY3RseSB0byAyMDI2Ljk1IG9uCnRo
ZSBMVFMgYnJhbmNoLCBhbmQgc28gbWlzc2VkIHRoZSBjdXN0b20gcGF0Y2ggZHJvcCkuCgpEcm9w
IHRoZSBub3ctdW5uZWVkZWQgcGF0Y2ggdG8gZml4IHRoZSBidWlsZCBmYWlsdXJlLgoKU2lnbmVk
LW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90aG9yZUBib290bGluLmNvbT4KLS0t
CiAuLi4vMDAwMS1zY3AtZml4LWJ1aWxkLXdpdGgtZ2NjLTE0LngucGF0Y2ggICAgICAgICB8IDQw
IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0MCBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9wYWNrYWdlL2Ryb3BiZWFyLzAwMDEtc2NwLWZpeC1idWlsZC13aXRoLWdj
Yy0xNC54LnBhdGNoIGIvcGFja2FnZS9kcm9wYmVhci8wMDAxLXNjcC1maXgtYnVpbGQtd2l0aC1n
Y2MtMTQueC5wYXRjaApkZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMGMyYjVjYmRiNTBm
Li4wMDAwMDAwMDAwMDAKLS0tIGEvcGFja2FnZS9kcm9wYmVhci8wMDAxLXNjcC1maXgtYnVpbGQt
d2l0aC1nY2MtMTQueC5wYXRjaAorKysgL2Rldi9udWxsCkBAIC0xLDQwICswLDAgQEAKLUZyb20g
MGM2NzM3MjI1NzU3NWY2ZWM1OTM2NGFiYTVjYTU3OWMxMjZiNzY3OCBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKLUZyb206IFZveGVsIDx2b3hlbEBhbmRyZWV2Lm1zay5ydT4KLURhdGU6IFR1ZSwg
MjEgSnVsIDIwMjYgMTk6Mjg6MDAgKzAyMDAKLVN1YmplY3Q6IFtQQVRDSF0gc2NwOiBmaXggYnVp
bGQgd2l0aCBnY2MgPj0gMTQueAotTUlNRS1WZXJzaW9uOiAxLjAKLUNvbnRlbnQtVHlwZTogdGV4
dC9wbGFpbjsgY2hhcnNldD1VVEYtOAotQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdAot
Ci1GaXhlcyBidWlsZCBlcnJvcnMgc2VlbiB3aXRoIGdjYyAxNC54OgotCi1zcmMvc2NwLmM6IElu
IGZ1bmN0aW9uIOKAmHNpbmvigJk6Ci1zcmMvc2NwLmM6MTIxNDozMjogZXJyb3I6IGltcGxpY2l0
IGRlY2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmGFzY2lpX2lzZGlnaXTigJkKLSBbLVdpbXBsaWNp
dC1mdW5jdGlvbi1kZWNsYXJhdGlvbl0KLQotc3JjL3NjcC5jOiBJbiBmdW5jdGlvbiDigJhva25h
bWXigJk6Ci1zcmMvc2NwLmM6MTUwMToyMjogZXJyb3I6IGltcGxpY2l0IGRlY2xhcmF0aW9uIG9m
IGZ1bmN0aW9uIOKAmGFzY2lpX2lzYWxwaGHigJkKLSBbLVdpbXBsaWNpdC1mdW5jdGlvbi1kZWNs
YXJhdGlvbl0KLQotVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS9ta2ovZHJvcGJlYXIvcHVs
bC80NzQKLQotU2lnbmVkLW9mZi1ieTogQmVybmQgS3VobHMgPGJlcm5kQGt1aGxzLm5ldD4KLS0t
LQotIHNyYy9zY3AuYyB8IDEgKwotIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQotCi1k
aWZmIC0tZ2l0IGEvc3JjL3NjcC5jIGIvc3JjL3NjcC5jCi1pbmRleCBkNzI2NmZkZC4uNjMzYjRk
YmEgMTAwNjQ0Ci0tLS0gYS9zcmMvc2NwLmMKLSsrKyBiL3NyYy9zY3AuYwotQEAgLTgxLDYgKzgx
LDcgQEAKLSAjaW5jbHVkZSAiY29tcGF0LmgiCi0gI2luY2x1ZGUgInNjcG1pc2MuaCIKLSAjaW5j
bHVkZSAicHJvZ3Jlc3NtZXRlci5oIgotKyNpbmNsdWRlICJkYnV0aWwuaCIKLSAKLSB2b2lkIGJ3
bGltaXQoaW50KTsKLSAKLS0tIAotMi40Ny4zCi0KCi0tLQpiYXNlLWNvbW1pdDogMGI0MjZkZmMx
MDg4NjBkZGNjNGIyNDFhODkxZjZmYzhjYzU3NGJkNQpjaGFuZ2UtaWQ6IDIwMjYxMjI3LWRyb3Bi
ZWFyX2J1aWxkX2ZhaWx1cmUtZTY0NDllNDE2MmFhCgpCZXN0IHJlZ2FyZHMsCi0tICAKQWxleGlz
IExvdGhvcsOpIDxhbGV4aXMubG90aG9yZUBib290bGluLmNvbT4KCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVp
bGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290Cg==
