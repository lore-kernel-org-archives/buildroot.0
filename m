Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542EE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WqbLJJg5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QfO3XuUb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B49EE60A42;
	Thu, 24 Dec 2026 23:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-91YJLFbtyA; Thu, 24 Dec 2026 23:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 52BED60A86
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154662;
	b=o5ahgh9wH2V6utTn2tec96rIIuGPCYzE1qDpl5hrD8yJzrzK2YKY6aADTBMwb3G4KDY9
	 zgEVZAWgEXVOoDlw4TsUmqz1xAmI5sAIfno9SOlq9MSZvtl9TY1qnA4hpe8PVK8uRTPOr
	 Blc3R6Z6El6xScmtzR31KMJUk7p5ypvkv7WdH2+LgotCi/M2oV1bP8t3mViWyLBw8rv/x
	 Xc96Eie7E6psO9sQvPWjBdiueOWnw+dYqSI0are8oKNDWLMb6EKP6YsAVqtD777zeaB+U
	 lnVU9T+GHXYmBQPOie2XA7VKmKlu1pfQaqL8/BDlr1DIvS4hREFKvp3LIpZkVVbs9jA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To:Sender;
	bh=ilpy+VlLFBaopg346njQx7eWIIfBpaegJOhlY8eaw0k=;
	b=BsapMrOTqv4SwPimWwZMJk29KZSjhk32Bxwc7ObklgxttEBlPmEYZoYugMv1vAxn1S7B
	 y6lBrj9cEtTBjP9AzifQriG91bkmNvq5utI6G5NIhn11LAU07J/GdDrRtmleN0xC/O4EM
	 xQQxCotcsNncm3SKeieJRFHIinYprhyM7CQgkJCSPYiHTHlKOQxCwiAlQXW5L77brfOJ9
	 2GqRLSO4MtrRlf9qPfERXQrOeEIJ5t97uScv/hOYo0ZZ4/BW2zflkzoA2PIeTtuaeqovs
	 f3+X7FqO3aw5PzNn5OEQPfI6qvqd+S2O0EUrnW5fxab0HF8tDICMuunc5wGPaAxAD1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154662;
	bh=ilpy+VlLFBaopg346njQx7eWIIfBpaegJOhlY8eaw0k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WqbLJJg5TiYYxcjBrB2uF57UQ2BPxKVHbP7zTzFi7QN6+/2BZelUBV01fi6qSeOrY
	 6ukCguou9FSmipquYt61DQx21WeFXCxPlodSHkb01hrMjmvRn/qAsOvV/NVJl4K7Mx
	 8CBgJnuIQjCKc4nQ/w8w5GJpZN78i5LoFd1aPKHg76wyLMOvHKSHvcm8BngLcd2GKB
	 MqQO+7TD1aS6xz6CVMJAt+xfRmCkRn4CvZMowADp2j1eLn18mfahPzeTJjtlTOX39I
	 9rlEjuD7dYZKqphEX4CBWZw1ZRYYigJBGcgrDgbB+qB8LxClUKaYov6tz8gYeqHLRz
	 h+5dDbUT/TPwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52BED60A86;
	Thu, 24 Dec 2026 23:24:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A082E389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9DE0E40048
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cmviM9Qpp1Nt for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 30D23400AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QfO3XuUb
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 30D23400AE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsAKx0dWUbYILgsAKxbuwR; Fri, 25 Dec 2026 00:24:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154648; bh=Z84pAlWk2BXDGfeXHNzjz7WFmL4V6uxZd7D0GqXthI8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=QfO3XuUb6M9HCVkKMa/nD7+0y64VBwAwd6y+2zsAxXvIBnFOGYClpMN9N6YMNupKL
 5Rk4QkAPvctn+WIdE/loqJGfHIPRsgiKHWdcuQPffMaTJPWvPAcDKefwKIilQTXMv+
 XdeYdnV02UWb6gBgJkLk65xJQKZ/bZij/d43QMkmNdRmEomc647fqLBB/PHVvhlu7X
 MZ3O+y5ggAr1+Q0o1z9I6pXl2Zz0RSE5vrQ80AUHxXSLPQmGUjGolQRnJL4u1J60XL
 mvzoMdTTPP2Sjya5Kf7AcQpy8w9RJ11lQsUhHaeKreDEbKw0N9IZLskqIb2QCl8KJr
 xTKLwrHLnuavg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ivan Castell <icastell@circontrol.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.10181128078232235593@benettiengineering.com>
In-Reply-To: <179812107383.3799525.5138375922486751043@benettiengineering.com>
References: <DU2PR05MB10812CD5D89A78E79B0034402A33D2@DU2PR05MB10812.eurprd05.prod.outlook.com>
 <179812107383.3799525.5138375922486751043@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============9177445742512757135=="
X-CMAE-Envelope: MS4xfOu0A0WZ6u1lgqg3buyqGnDcNtlSmLfiOoIuidT+Fj23P6iYFvAzgiDYyCnxe3/poeOapnI9YxvdwX0OrVqyCgZX+pbDLKfo2h63z3XeYqEy8Rxzza1J
 c9fEVkgbami1Snxl3vhv7TmKEuNVcMXsbL3rLDoL2hYz9nuk5/OlTwL4qx+9BalY/De3K3+3cr6B6xrobbVEZCjaOoyP9mURlLa9PugwHWkEK7gcAng/snjV
 rJczGqdZ0rM3Eba5vwxJgFsYps2yHQJ/JiPx5Y+Vcc8=
Subject: Re: [Buildroot] Activate http auth digest as nginx external module
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BASE64_LENGTH_79_INF,
	BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9177445742512757135==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Ivan,

I forgot the DEVELOPERS entry, which every new package needs. The
attached patch adds it:

    N:	Angel Ivan Castell Rovira <al004140@gmail.com>
    F:	package/nginx-http-auth-digest/

It means you get mailed about patches and build failures for this
package. Are you fine with that, and is this the right address?

Best regards
Giulio

--===============9177445742512757135==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="421-nginx-v2.patch"
MIME-Version: 1.0

RnJvbSBkOTU2MzZiM2UyOTA1YTFhZjUzMTcwOGQ3NGExNWYzMGFlNmYyMTU4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBBbmdlbCBJdmFuIENhc3RlbGwgUm92aXJhIDxhbDAwNDE0MEBnbWFpbC5jb20+CkRhdGU6IFR1ZSwgMTAgRGVjIDIwMjQgMTU6
MDg6MTUgKzAxMDAKU3ViamVjdDogW1BBVENIXSBwYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3Q6IG5ldyBwYWNrYWdlCgpBbGxvdyBuZ2lueCB0byBzZXJ2ZSBsb2NhdGlvbnMgdXNpbmcgSFRUUCBEaWdlc3QgYXV0aGVudGljYXRpb24uCkJ1aWxkIHRoZSBl
eHRlcm5hbCBtb2R1bGUgaW50byBuZ2lueCB3aGVuIHNlbGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5nZWwgSXZhbiBDYXN0ZWxsIFJvdmlyYSA8YWwwMDQxNDBAZ21haWwuY29tPgpbR2l1bGlvOiByZWJhc2UgdGhlIG1lbnUgZW50cnksIGZpeCBLY29uZmlnIHdo
aXRlc3BhY2UsIGFkZCBoYXNoZXMsCiB1c2UgdGhlIHBhY2thZ2UgZGlyZWN0b3J5IGZvciAtLWFkZC1tb2R1bGUgYW5kIGFkZCBhIERFVkVMT1BFUlMgZW50cnldClNpZ25lZC1vZmYtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgotLS0KIERFVkVMT1BFUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMyArKysKIHBhY2thZ2UvQ29uZmlnLmluICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiBwYWNrYWdlL25naW54LWh0dHAt
YXV0aC1kaWdlc3QvQ29uZmlnLmluICAgICAgIHwgMTggKysrKysrKysrKysrKysrKysrCiAuLi4vbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5oYXNoICAgICAgICAgICAgICAgIHwgIDMgKysrCiAuLi4vbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tayAgICAgICAgICAg
ICAgICAgIHwgMTQgKysrKysrKysrKysrKysKIHBhY2thZ2UvbmdpbngvbmdpbngubWsgICAgICAgICAgICAgICAgICAgICAgICAgfCAgNSArKysrKwogNiBmaWxlcyBjaGFuZ2VkLCA0NCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGFja2FnZS9u
Z2lueC1odHRwLWF1dGgtZGlnZXN0L0NvbmZpZy5pbgogY3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2gKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL25naW54LWh0dHAt
YXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tawoKZGlmZiAtLWdpdCBhL0RFVkVMT1BFUlMgYi9ERVZFTE9QRVJTCmluZGV4IDIwNWNjMjI3NGMuLmYxMzczY2YyZDIgMTAwNjQ0Ci0tLSBhL0RFVkVMT1BFUlMKKysrIGIvREVWRUxPUEVSUwpAQCAt
MjIxLDYgKzIyMSw5IEBAIEY6CXBhY2thZ2UvenN0ZC8KIE46CUFuZHJleSBZdXJvdnNreSA8eXVyb3Zza3lAZ21haWwuY29tPgogRjoJcGFja2FnZS9yYXVjLwogCitOOglBbmdlbCBJdmFuIENhc3RlbGwgUm92aXJhIDxhbDAwNDE0MEBnbWFpbC5jb20+CitGOglw
YWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvCisKIE46CUFuZ2VsbyBDb21wYWdudWNjaSA8YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4KIEY6CWJvYXJkL2ZyaWVuZGx5YXJtL25hbm9waS1uZW8tYWlyLwogRjoJYm9hcmQvc2lwZWVkL2xpY2hlZV9y
di8KZGlmZiAtLWdpdCBhL3BhY2thZ2UvQ29uZmlnLmluIGIvcGFja2FnZS9Db25maWcuaW4KaW5kZXggMDQ3NzQ3NDg2NS4uYjk3ODQxMjU2ZCAxMDA2NDQKLS0tIGEvcGFja2FnZS9Db25maWcuaW4KKysrIGIvcGFja2FnZS9Db25maWcuaW4KQEAgLTI1OTUsNiAr
MjU5NSw3IEBAIGVuZG1lbnUKIGlmIEJSMl9QQUNLQUdFX05HSU5YCiBtZW51ICJFeHRlcm5hbCBuZ2lueCBtb2R1bGVzIgogCXNvdXJjZSAicGFja2FnZS9uZ2lueC1kYXYtZXh0L0NvbmZpZy5pbiIKKwlzb3VyY2UgInBhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRp
Z2VzdC9Db25maWcuaW4iCiAJc291cmNlICJwYWNrYWdlL25naW54LW1vZHNlY3VyaXR5L0NvbmZpZy5pbiIKIAlzb3VyY2UgInBhY2thZ2UvbmdpbngtbmF4c2kvQ29uZmlnLmluIgogCXNvdXJjZSAicGFja2FnZS9uZ2lueC11cGxvYWQvQ29uZmlnLmluIgpkaWZm
IC0tZ2l0IGEvcGFja2FnZS9uZ2lueC1odHRwLWF1dGgtZGlnZXN0L0NvbmZpZy5pbiBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9Db25maWcuaW4KbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMC4uODRiNmIzYTdmOAotLS0gL2Rl
di9udWxsCisrKyBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9Db25maWcuaW4KQEAgLTAsMCArMSwxOCBAQAorY29uZmlnIEJSMl9QQUNLQUdFX05HSU5YX0hUVFBfQVVUSF9ESUdFU1RfTU9EVUxFCisJYm9vbCAibmdpbngtaHR0cC1hdXRoLWRpZ2Vz
dC1tb2R1bGUiCisJZGVwZW5kcyBvbiBCUjJfUEFDS0FHRV9OR0lOWF9IVFRQCisJaGVscAorCSAgTmdpbnggRGlnZXN0IEF1dGhlbnRpY2F0aW9uIG1vZHVsZQorCisJICBUaGUgbmd4X2h0dHBfYXV0aF9kaWdlc3QgbW9kdWxlIHN1cHBsZW1lbnRzIE5naW54J3Mg
YnVpbHQtaW4KKwkgIEJhc2ljIEF1dGhlbnRpY2F0aW9uIG1vZHVsZSBieSBwcm92aWRpbmcgc3VwcG9ydCBmb3IgUkZDIDI2MTcKKwkgIERpZ2VzdCBBdXRoZW50aWNhdGlvbi4gVGhlIG1vZHVsZSBpcyBjdXJyZW50bHkgZnVuY3Rpb25hbCBidXQKKwkgIGhhcyBv
bmx5IGJlZW4gdGVzdGVkIGFuZCByZXZpZXdlZCBieSBpdHMgYXV0aG9yLiBBbmQgZ2l2ZW4KKwkgIHRoYXQgdGhpcyBpcyBzZWN1cml0eSBjb2RlLCBvbmUgc2V0IG9mIGV5ZXMgaXMgYWxtb3N0CisJICBjZXJ0YWlubHkgaW5zdWZmaWNpZW50IHRvIGd1YXJhbnRl
ZSB0aGF0IGl0J3MgMTAwJSBjb3JyZWN0LgorCSAgVW50aWwgYSBmZXcgYnVnIHJlcG9ydHMgY29tZSBpbiBhbmQgc29tZSBvZiB0aGUgdW5rbm93bgorCSAgdW5rbm93bnMgaW4gdGhlIGNvZGUgYXJlIGZsdXNoZWQgb3V0LCBjb25zaWRlciB0aGlzIG1vZHVsZQor
CSAgYW4gYWxwaGEgYW5kIHRyZWF0IGl0IHdpdGggdGhlIGFwcHJvcHJpYXRlIGFtb3VudCBvZgorCSAgc2tlcHRpY2lzbS4KKworCSAgaHR0cHM6Ly9naXRodWIuY29tL3NhbWl6ZGF0Y28vbmdpbngtaHR0cC1hdXRoLWRpZ2VzdApkaWZmIC0tZ2l0IGEvcGFja2Fn
ZS9uZ2lueC1odHRwLWF1dGgtZGlnZXN0L25naW54LWh0dHAtYXV0aC1kaWdlc3QuaGFzaCBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAw
MC4uNDI2NjkyODdmOAotLS0gL2Rldi9udWxsCisrKyBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2gKQEAgLTAsMCArMSwzIEBACisjIExvY2FsbHkgY29tcHV0ZWQKK3NoYTI1NiAgYmZmYzMyYmRiMDlm
N2VkNDI3ZDEyZjM5YWMzNTUwYmNiODUxZmRmMDFhMTRhYzgzNzBjZjU3MTVkZDRmMTM0NSAgbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC01YTJjYWU0ODEyZDhhMWJhNWY4M2RmYmNiOGQwNDNkMDVjOGU2Zjk3LWdpdDQudGFyLmd6CitzaGEyNTYgIDViYzA0YjJlNmQw
NTU1NDc1YjViZjY2MjAwYzA0ZDcwZGE5ZjBkOTBhODkyZmM3ZjliODNiZWI2MzczMzY4ZmIgIExJQ0VOU0UKZGlmZiAtLWdpdCBhL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lm1rIGIvcGFja2FnZS9uZ2lueC1o
dHRwLWF1dGgtZGlnZXN0L25naW54LWh0dHAtYXV0aC1kaWdlc3QubWsKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMC4uMGQ0YWMyYjIzOQotLS0gL2Rldi9udWxsCisrKyBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1o
dHRwLWF1dGgtZGlnZXN0Lm1rCkBAIC0wLDAgKzEsMTQgQEAKKyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCisjCisjIG5naW54LWh0dHAtYXV0aC1kaWdlc3QKKyMK
KyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCisKK05HSU5YX0hUVFBfQVVUSF9ESUdFU1RfVkVSU0lPTiA9IDVhMmNhZTQ4MTJkOGExYmE1ZjgzZGZiY2I4ZDA0M2Qw
NWM4ZTZmOTcKK05HSU5YX0hUVFBfQVVUSF9ESUdFU1RfU0lURSA9IGh0dHBzOi8vZ2l0aHViLmNvbS9zYW1pemRhdGNvL25naW54LWh0dHAtYXV0aC1kaWdlc3QKK05HSU5YX0hUVFBfQVVUSF9ESUdFU1RfU0lURV9NRVRIT0QgPSBnaXQKKworTkdJTlhfSFRUUF9B
VVRIX0RJR0VTVF9MSUNFTlNFID0gQlNELTItQ2xhdXNlCitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX0xJQ0VOU0VfRklMRVMgPSBMSUNFTlNFCisKKyQoZXZhbCAkKGdlbmVyaWMtcGFja2FnZSkpCmRpZmYgLS1naXQgYS9wYWNrYWdlL25naW54L25naW54Lm1rIGIv
cGFja2FnZS9uZ2lueC9uZ2lueC5tawppbmRleCBlODUxYmM0OGY2Li44MTZkMGI1ZWFlIDEwMDY0NAotLS0gYS9wYWNrYWdlL25naW54L25naW54Lm1rCisrKyBiL3BhY2thZ2UvbmdpbngvbmdpbngubWsKQEAgLTI2Nyw2ICsyNjcsMTEgQEAgTkdJTlhfQ09ORl9P
UFRTICs9IFwKIGVuZGlmICMgQlIyX1BBQ0tBR0VfTkdJTlhfU1RSRUFNCiAKICMgZXh0ZXJuYWwgbW9kdWxlcworaWZlcSAoJChCUjJfUEFDS0FHRV9OR0lOWF9IVFRQX0FVVEhfRElHRVNUX01PRFVMRSkseSkKK05HSU5YX0NPTkZfT1BUUyArPSAtLWFkZC1tb2R1
bGU9JChOR0lOWF9IVFRQX0FVVEhfRElHRVNUX0RJUikKK05HSU5YX0RFUEVOREVOQ0lFUyArPSBuZ2lueC1odHRwLWF1dGgtZGlnZXN0CitlbmRpZgorCiBpZmVxICgkKEJSMl9QQUNLQUdFX05HSU5YX1VQTE9BRCkseSkKIE5HSU5YX0NPTkZfT1BUUyArPSAkKGFk
ZHByZWZpeCAtLWFkZC1tb2R1bGU9LCQoTkdJTlhfVVBMT0FEX0RJUikpCiBOR0lOWF9ERVBFTkRFTkNJRVMgKz0gbmdpbngtdXBsb2FkCi0tIAoyLjQ3LjMKCg==

--===============9177445742512757135==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============9177445742512757135==--
