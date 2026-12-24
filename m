Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECA7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 12:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dj6ZBpYO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 761DA60601;
	Thu, 24 Dec 2026 12:56:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r-gjs4vP5CaS; Thu, 24 Dec 2026 12:56:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8434560678
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798116973;
	b=k9TL79gnCin76wUqiKBpI9ifbT7RtnVGg4XBqTi0/mFmp18mkXjgXTPXyTxhV1zhwEf+
	 wJvFhE62R9u6QWz8dqNnGaOCc137XcredsArhQwaSxa5ZcHP06joEUn6mTzGv93UzvrCy
	 Qe/+VbuQ6YFMUS5kBiHeRdfw1E426JbzttBqZ9bk0tV8AFmKx3vz+V96kj+fmxr/b6G+B
	 cnUR+4rMbi79i0HPbTohiFCNxNOet4Bw5TaWUKl58Yvx9i53kxRhmqDDfZh8Cp+kTWTd+
	 sxohe7eHw2VEvJvciLWonD1EF6utsJ82WxPJ/Et8AyAsjuWorJ7UZ/xlIgpYSe7vmOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798116973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oIo3efRJh7adl4Zy4B9bybePpu5jbzzB5xvA3B2uFS4=;
	b=FD1yom4ZjrlYobArTVrqsbndtMmqloMaTwdRSPyE9ex3fZZ3dWPsqxpVv67n6qv/5uGu
	 caCCY+/WFxGMJqN3PA5K+K/cttlK2pK45Qel5g6tqCTcs9IdYtRpWLoZcSK6A8HOU/Oob
	 fxU83TTl3VjJsxCxRqBpMjLKOLa4OEcUgFhErbgfN6CR4oScrmSQo50E0w1RWrBYn9h9g
	 32dwmoruY/nATdl41cVJOtiFHpGzl4YDSw3Ezgzn3xLtNBpipLHibkmG2hGHCNUML6kih
	 GuKMABdwWVLFO12oHnvKNIIdCRpLD5jwLjC3TbEAlL1lj8P4ks4Uuys2AEmAvQdn74g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798116973;
	bh=oIo3efRJh7adl4Zy4B9bybePpu5jbzzB5xvA3B2uFS4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=dj6ZBpYOf+OpcPGltRB2AkoUVG/eyeurUkR9zYsYjBn0iSZi2Q5jLhjMDWSZ7CgK6
	 Nx4Ha93qJWOx7mDG8FMEAua6c/B7hgUgireQCIZdTpAV9O0LSvX5vcpiQgy1meAOaI
	 1vPjjTgBYrXl61B5Lurn1NWRhL/VkdKOIoYWR0rQl85UwPIcSQDswz3zTy6MMxeY7h
	 wI2usLAZxOGInGvRBmEsFXz9E29AwxOzo1slM3Lr2HtEsuhG0tPHt+cAK9lu9w5D2W
	 xZUhu9FlZZg6q0Cyq3YFz7QtxgnhiFzdaewkksnvu30RSuLeurUHffphSPHzqmeVRo
	 P7g6n5e13c7tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8434560678;
	Thu, 24 Dec 2026 12:56:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75A553A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B3A0400A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eGmKQms4xAjs for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 12:56:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 366914008F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 366914008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:56:09 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so22031845e9.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 04:56:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798116967; x=1798721767;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9+4dZpvvIB9dHuNqZ/QTt2XJq7saH35pE/UwKMHAaoY=;
 b=dnHxLRtZRsqdrGOu9v5fm3e2zYgJsRSVubKfbF+xAmQ3ZadbZGuK3nEKxD2HZwIup8
 je8mSO4hHxPt+lZoYd0XtOkB4dUj0puRTwX7mazgfY4uFEKC2LWU8/M+INmRwSE4OP48
 y6YcRBT9G5C/p3UAEcbmJz07nYIV8NW8i6B8P50CzHdc9RHK3xLqK0n4PyRWlAmRMa1Z
 XLSLTHGvZV48Koh4U/+JSl/+CXlXhYkI4c8n7v2GUUy6Qal8EGt5eyzRtErS1XhQyHSw
 i7UFF6L6SkAg5j+1aF34it4vwPQLlQ8KAiraBEtUQJKGH5p5mKrdbI5NopcX1KfGieIQ
 CUGw==
X-Gm-Message-State: AB4q+uFmeTzbqGHBrf7/07YU/bF2hlGio3w1PTk4rPVAUVPZpXBelYTd
 vDjqKQiM8sHLRrUKzrvWH7sLPbf/RwJzYE5wqTPlDhWfZTURjS76vniCWs9eIzP2Tbz4jciPZre
 7Mc9DnZU=
X-Gm-Gg: AZFdTZfk03KbqT5+ImWFGIWKIGf5rF48Qqy/R/BrX9NRmIgffrk7czLJd1AVziKBTU3
 TmR/2xo+pLFXBww1cy8eFiCsFqRk2u8ByqBXCHD4gyrzZfVKviSIiIcchtTac24bxwB7FND3cVj
 HgFu/iEVL1QAgiIbP8VWfHCl9y0cCWkin61Zkf8+YXYDlD2Q4AqZWNsg8W+Vma6PF/XJWw594qn
 ezGtUFIvYdsPQzcpVTO9e16r6w5MDUwY3QNHW20sKuTn4p03/p8bXMXGZTKJSwICsqdRVGStVfP
 4KwmhujkjeW05WkXM42mm4xAQXO/rDcjCX8SfTIJtmPvbbdYpOEsNDkxB6nt9HRE9UXQMRa5BPX
 Sbo3N94313UNT6ZPOyS+riL/vCqH/F4BoEmdr/bmQI9VA1BJFl7g659EJuFN1RR9pXUZuevGQw0
 y2siW8MHKzKrXSQYbu+PS4W0AKkbPftnEWOcwUhEiCes/nRV8nx+uC304cVGpBC5nKjlNjcMOJw
 js6zfSb1L6/WUPtI7eRr1N4ao6zW9ZsXzuRpvvE6e13uuozJPV/jEmkrRINp32tIAgJm9xLrEo/
 TbZ6yEP6VExiLubGOaQFrFH6HFgMT1gEqusMzUGF/3SLtQ3tiPXTRF+LYCq1AAo6+MnfXV1Ysw=
 =
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id
 5b1f17b1804b1-4bdcf8e49b7mr156236655e9.28.1798116967350; 
 Thu, 24 Dec 2026 04:56:07 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm253528155e9.13.2026.12.24.04.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:56:07 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 24 Dec 2026 13:56:00 +0100
Message-ID: <20261224125604.894219-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/tvheadend: backport patch for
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
a2FnZS90dmhlYWRlbmQvMDAwMi1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1pbi1ydHNwX2Rl
c2NyaWJlX2RlY29kZS1HLnBhdGNoCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS90dmhlYWRlbmQvMDAw
Mi1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1pbi1ydHNwX2Rlc2NyaWJlX2RlY29kZS1HLnBh
dGNoIGIvcGFja2FnZS90dmhlYWRlbmQvMDAwMi1ydHNwLWJvdW5kLXRyYW5zcG9ydC10b2tlbi1p
bi1ydHNwX2Rlc2NyaWJlX2RlY29kZS1HLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4
IDAwMDAwMDAwMDAuLjMzOWViMDRmMTkKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL3R2aGVh
ZGVuZC8wMDAyLXJ0c3AtYm91bmQtdHJhbnNwb3J0LXRva2VuLWluLXJ0c3BfZGVzY3JpYmVfZGVj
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
