Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD57606A322
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l+DnIR+U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA1E16068B;
	Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LVvF30GwAGeK; Thu, 24 Dec 2026 12:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4C54606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798116981;
	b=YHkE91IXofdy/5hjDDz0uR4wrc4MapfOQNFoqg1+vXe+VpyjgpEIdkScWC0YDzTpcRWH
	 0QhcKajzK8ghQJF3ZP2ztujZvwNJeUGbKwLwn4/uaRnPbD4OJthzNdgsTiEtbuxr9pX3P
	 VjdiYnZhkahy4i7veWMrp0IbPuCixm6TTT+OWd6EwxfLUrzQrF6PJBv7QK39Rxhzpgm9y
	 J7OYSJ89ZZ6v3ljPiflI5dwkx4+tjcC7V/MOwHJnMVjLJN5cWWrl+krihS3/u3rOwmQ9C
	 9hyOiGCFHNxp/WZBet45Ab4Z3rI1dsqBPVZRC+9TPyxLmzcnDK3Hl7AYR+jsXMk683Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798116981;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=whiv4vZpQ960d3GpC6Ej8+LCGY+5a7IX9ucKTw+eLSo=;
	b=PD3oQ0hU6HU+WJ9Z4rfO4EuMDVy+RQ9CE/KFJY+zYGiIQ2mLQIUOEt3/w5co54FhzOeN
	 hdx5aM1JtcAbqAuQDE4OWshn1X6E/nBXQvIgyGMGYqTxu9CAY+u11KEvwEc1agew57X6o
	 8rGX4+b+wQpOG1lEwxzSAf8TybL+WzkyR1aDJY2kWLU17NqNEjRi7ndVQYxkr73RJ+cXX
	 5pQjRfXDQL6XWW+FMJ0+0ZQhIV0qd5EMFb9dQsmdzLG8gdn6h8yhNRITRTorqFprJSDvW
	 MmPXBCrqtf7NAyMxK+YOFIEv++iV6KPCb1Uf0PDNQE8ESTyGVuCAVuKtx472YwJeu4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798116981;
	bh=whiv4vZpQ960d3GpC6Ej8+LCGY+5a7IX9ucKTw+eLSo=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=l+DnIR+UXXrj+UE4XJcQAbN11UDWRSgd78/i8sBjw/e/Pbiq984RXicn7OZhvKkP6
	 9cwdg+vKHAilP2rMMBBDn2UjIqyYtEo/v816FQ2MiWz05vt5/cKSJTADspvxNz0WU2
	 z8Idjcwpgr670QxllmYburlBLs8qVUa6l75L5eRH9zPlY3Yiq9E6dcQX/7MkjYKmhH
	 WEk8aUfsmQJHcUyPqT/L9DGOdd/873r1M8R4Eh7L6GQ6y9qgSPf3hQkAMEY84fvW0v
	 6BWbQbAAc2O85PGpOVuOfMWGLq/XkJzj4Fa/4G/GlXCXJp+DgWqNadl+xFHGA5+XK1
	 jr+i7Ym353pOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4C54606A0;
	Thu, 24 Dec 2026 12:56:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 31BC31A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F62A400A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ID8ywXjWiFiE for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 12:56:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E51DB4008F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E51DB4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:18 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so17972215e9.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 04:56:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798116977; x=1798721777;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mlr+KbztPW3A8fzih3KrZVnOrlxWiHeIOgoklND8JYk=;
 b=IP7kgosYesHor3RqlNeH7T8mO4NCwXYjs2cXHhcP2/T67At+2+MdqS//kMEkxDPKxz
 FolHH69dAK6Uw3eL/weSKXaFn3gzwCqk0xmKIrqIeDA9lOF2/AAfoWY6jxkiNjZ1GSyP
 3WWonJm49w2+YTJDRfa0UB0Cm0aJxdOCNCfFptRct5Tw5gjnaZCDXAWX83Dbktv1+f3r
 o4o6w5AelHnf0VvRBppaV0cx++9ZJ0/FthlwL7M7D5P13IQ6qm8Sa23AdDXlHH8IGRO0
 uNxUol0NNojP1KrcTF15gVIGuhuUYHn7tSVJS5WHBCjsnhe5ITdhc/6ydF4jRn6VkQzw
 InMA==
X-Gm-Message-State: AB4q+uEcZ6Y6WjyatflMpy4XO5p4Aq4Sb5V7fN45TLld9KVu2oENPxDH
 zLO5+K+n+fMJ5xWVQHr/g2DdOkDWCuJjQUAt6dpmJTBBBUF3zvgASYW5jzN7ZSPT0VF3LdKk3Hx
 WqmC1VYM=
X-Gm-Gg: AZFdTZdd9Deqa6TyXJxvEXsgltf4f8THJxWopLihv2LGULLB9OMVVJ82QhgHTBDcbqk
 XU9Bn1q16adDSlU6wDGeJXXm1ePeLvyQmf/K2SAw/O33WL54+MR4UE67zYXlf1PduFHFVx2H2xE
 MLQoqP0lcSsb6T/yHOa8yxQTUwRWF/UPodVDHG7/0gna78rFQmq2kJqL49V4EjTIUJdovscd5/z
 QdQ0QMARiYtUfVRbvuDDrnHlc/byHZEw02ZwiEK7Lq51BxoSrNTTXxDWVMnnlezTAaZw5WoYiU6
 rLYObvR7PIhyYsQ9nHvJ6JAzS4c31mluHR5lirYIXF69umgNaLM4zwYU1qYBPAZqRQ80oCzFFUA
 ATjwAmN6u4O3mSvZFR3u2bKom+k2r+7l52XoJ0DW849lSg+hpE2fjzJeHaW50Umvxtjy2u2jLCy
 5TkSUMsUYkonm3JNvEaTTnLwFCjHxlvLO69b3299Q/pyWN3oiVDP0ca+TWcuoCvbIfd8h4ia42U
 xwFb8nexhYDiHhn4HEV0Vp1fAde5F+8lh03r/GgzWKgdNK5qUce7TTvqgqouKssEt1kCfOOAQF3
 8SJTN9ccRuyw2vV3R6lL6Ga3VbYqr0NoWL762xJvmhmpDbVV4QVCbyu03drDV2tc+vx26+frZw=
 =
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id
 5b1f17b1804b1-4bdcf8e4c44mr159752585e9.33.1798116977069; 
 Thu, 24 Dec 2026 04:56:17 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm37038047f8f.23.2026.12.24.04.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:56:16 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 24 Dec 2026 13:56:12 +0100
Message-ID: <20261224125614.894272-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2026.11.x] package/tvheadend: backport patch for
 GHSA-mxhp-28f4-498r
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LSBHSFNBLW14aHAtMjhmNC00OThyOiBTdGFjayBidWZmZXIgb3ZlcmZsb3cgaW4gdGhlIFJUU1Ag
Y2xpZW50IG9mIHRoZQogIElQVFYgaW5wdXQuIEEgbWFsaWNpb3VzIHNlcnZlciBjYW4gdHJpZ2dl
ciBpdCB3aXRoIGEgbG9uZyB0cmFuc3BvcnQKICB0b2tlbiBpbiBpdHMgYW5zd2VyIHRvIERFU0NS
SUJFLgoKRm9yIG1vcmUgaW5mb3JtYXRpb24sIHNlZToKCiAtIGh0dHBzOi8vZ2l0aHViLmNvbS90
dmhlYWRlbmQvdHZoZWFkZW5kL2NvbW1pdC8xZDhlOGI5MDkyNzc2Nzk1MjIxZjRmNWU2Y2FjMDI0
YzE1MTI5Njc4CgooYWx0ZXJuYXRpdmUgdG8gY29tbWl0IGNmNGNjNTkxMWNhYTNmZTJhZTNmYTUz
NTMxNzM0NTA4MzFmZDk5YzApCkFzc2lzdGVkLWJ5OiBMTE0KU2lnbmVkLW9mZi1ieTogUmFwaGHD
q2wgTcOpbG90dGUgPHJhcGhhZWwubWVsb3R0ZUBtaW5kLmJlPgotLS0KIC4uLnBvcnQtdG9rZW4t
aW4tcnRzcF9kZXNjcmliZV9kZWNvZGUtRy5wYXRjaCB8IDI5ICsrKysrKysrKysrKysrKysrKysK
IDEgZmlsZSBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGFj
a2FnZS90dmhlYWRlbmQvMDAwMy1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1pbi1ydHNwX2Rl
c2NyaWJlX2RlY29kZS1HLnBhdGNoCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS90dmhlYWRlbmQvMDAw
My1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1pbi1ydHNwX2Rlc2NyaWJlX2RlY29kZS1HLnBh
dGNoIGIvcGFja2FnZS90dmhlYWRlbmQvMDAwMy1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1p
bi1ydHNwX2Rlc2NyaWJlX2RlY29kZS1HLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4
IDAwMDAwMDAwMDAuLjMzOWViMDRmMTkKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL3R2aGVh
ZGVuZC8wMDAzLXJ0c3AtYm91bmQtdHJhbnNwb3J0LXRva2VuLWluLXJ0c3BfZGVzY3JpYmVfZGVj
b2RlLUcucGF0Y2gKQEAgLTAsMCArMSwyOSBAQAorRnJvbSAxZDhlOGI5MDkyNzc2Nzk1MjIxZjRm
NWU2Y2FjMDI0YzE1MTI5Njc4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogS1VLIEhP
WUVPTiA8a3VraG95ZW9uMDdAZ21haWwuY29tPgorRGF0ZTogTW9uLCAxNCBEZWMgMjAyNiAyMjo1
MDoxNSArMDkwMAorU3ViamVjdDogW1BBVENIXSBydHNwOiBib3VuZCB0cmFuc3BvcnQgdG9rZW4g
aW4gcnRzcF9kZXNjcmliZV9kZWNvZGUoKQorIChHSFNBLW14aHAtMjhmNC00OThyKQorCitzc2Nh
bmYoIiVzIikgY29waWVkIHRoZSBtPXZpZGVvIHRyYW5zcG9ydCB0b2tlbiBmcm9tIHRoZSBSVFNQ
IERFU0NSSUJFIHJlc3BvbnNlIGludG8gY2hhciB0cmFuc3BvcnRbNjRdIHdpdGhvdXQgYSBsZW5n
dGggbGltaXQsIHNvIGEgbG9uZyB0b2tlbiBmcm9tIGEgbWFsaWNpb3VzIFJUU1AvU0FUPklQIHNl
cnZlciBvdmVyZmxvd2VkIHRoZSBzdGFjayBidWZmZXIuIExpbWl0IHRoZSBjb252ZXJzaW9uIHRv
ICU2M3MuCisKK1JlcG9ydGVkLWJ5OiBIb1llb24gS3VrIChHaXRIdWI6IGt1a2hveWVvbikuIEZv
dW5kIHdpdGggQUkgYXNzaXN0YW5jZSAoQW50aHJvcGljJ3MgQ2xhdWRlKS4KKworVXBzdHJlYW06
IGh0dHBzOi8vZ2l0aHViLmNvbS90dmhlYWRlbmQvdHZoZWFkZW5kL2NvbW1pdC8xZDhlOGI5MDky
Nzc2Nzk1MjIxZjRmNWU2Y2FjMDI0YzE1MTI5Njc4CitTaWduZWQtb2ZmLWJ5OiBSYXBoYcOrbCBN
w6lsb3R0ZSA8cmFwaGFlbC5tZWxvdHRlQG1pbmQuYmU+CistLS0KKyBzcmMvcnRzcC5jIHwgMiAr
LQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQorCitkaWZm
IC0tZ2l0IGEvc3JjL3J0c3AuYyBiL3NyYy9ydHNwLmMKK2luZGV4IDM0ZGRmMGVhZmMuLmE0MGQw
ODNjNWIgMTAwNjQ0CistLS0gYS9zcmMvcnRzcC5jCisrKysgYi9zcmMvcnRzcC5jCitAQCAtMjk1
LDcgKzI5NSw3IEBAIGludCBydHNwX2Rlc2NyaWJlX2RlY29kZShodHRwX2NsaWVudF90ICpoYywg
Y29uc3QgY2hhciAqYnVmLCBzaXplX3QgbGVuKSB7CisgICAgIH0KKyAgICAgaWYgKHN0cm5jbXAo
cCwgIm09dmlkZW8iLCA3KSA9PSAwKSB7CisgICAgICAgLy8gUGFyc2UgYW5kIHNlbGVjdCBSVFAv
QVZQRiBzdHJlYW0gaWYgYXZhaWxhYmxlIGZvciByZXRyYW5zbWlzc2lvbiBzdXBwb3J0CistICAg
ICAgaWYgKHNzY2FuZihwLCAibT12aWRlbyAlZCAlcyAlZFxuIiwgJnQsIHRyYW5zcG9ydCwgJnRy
YW5zcG9ydF90eXBlKSA9PSAzKSB7CisrICAgICAgaWYgKHNzY2FuZihwLCAibT12aWRlbyAlZCAl
NjNzICVkXG4iLCAmdCwgdHJhbnNwb3J0LCAmdHJhbnNwb3J0X3R5cGUpID09IDMpIHsKKyAgICAg
ICAgIHR2aHRyYWNlKExTX1JUU1AsICJkZXNjcmliZTogZm91bmQgdHJhbnNwb3J0OiAlZCAlcyAl
ZCIsIHQsIHRyYW5zcG9ydCwKKyAgICAgICAgICAgICB0cmFuc3BvcnRfdHlwZSk7CisgICAgICAg
ICBpZiAoc3RybmNtcCh0cmFuc3BvcnQsICJSVFAvQVZQRiIsIDgpID09IDApIHsKLS0gCjIuNTQu
MAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRy
b290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1
aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
