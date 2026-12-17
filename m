Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A55C606A68B
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L0vaXOL9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BA0141113;
	Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KiV6TBj3lYOM; Thu, 17 Dec 2026 17:47:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 678C041114
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529646;
	b=fkwMDMHcaCUVAB72DucIcH5jTeLqE+seNHNMqqDnI63JvGyQHZq6Fyml5LhHRDtVwWdd
	 Yn1udsNyIlvoOG6EX0pt4Jeesxp/Swf8xxnKB00qeJxJBgt5L07SPfPauTXD4yCdMODdl
	 pb//8SvVlmgplFerP5YSFIi3IM15BQQY3YzStdeO7eWEnUBk7ovxVq/DujR9EVeOgSS56
	 04hwsW25WFwyVFKXDoR6BKlEwFfV90wYDL6zYGAPIPFYbiSE9M/AiGpnGg5HACnC8tzTZ
	 YNEhTIGPCSeFlZMXYxls61/5rZtDFTQiRaEhjrLp8RzCzmTmQIkO2AtdlHaM88wwORA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Wn9FdjSTzFOH3693VlaxTdCPgo0RZYkuogDwrVV7mKk=;
	b=HbVSBNRWfJcgK78xxVLa14idRkQF00Yjjhp88XvJqd5WxlAr+RszqalxQ868zrNczd6O
	 4NdF3AbV5zIIvTDIR3jGZ6QXasWOUQjwEN8uzEE9UAFHMTkNrBqpseFED/PeO+xmR7xAu
	 vZy8ky6jNRZZvPP+vP/DocbSe/m3A+mwxUYyEIgvP6e/BEuZaTg73FcXg+FyQMd0walvv
	 h9KSoRrbjWauQlKMeomwOdJc9zFCTJCJHwDCGYKLsh6BaFxlsJdKRsLY4MMdEnNR+aAdn
	 3bZGzHV3G+ZNjuLPumcC21BKDy7GhhUv8Zs1UU6H7Wl4IK0Cu9ApnlS54ii5umnJrDA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529646;
	bh=Wn9FdjSTzFOH3693VlaxTdCPgo0RZYkuogDwrVV7mKk=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=L0vaXOL9y1tvICaQQgR4kQejS4K8hadO7lkCZFQ9Ihp8uPO3YmmIXAgNaTp05SoIK
	 zZCeXYdBLAOzp/FlkjtvaDjNrW3ATW/qBUb92di7Zx31NqpongTihipcRlciEYYuLL
	 ohyg/yk+8AEIM1GZxXPxzKZZ/di0KvdspCoTtSE+0w5IQYNphy2XzEX7WzL5jDgUt2
	 Y7gnpPCzEeOPnbXob8WOUt4zsENOeeL5nk8BUTWBy8sVL+VpTcw4A3JpbcjfvHVSTJ
	 3OZsGyYpm+fHbjHTbtBgtuSUBOkABJY18pskDezy5koMEG7NCL3PKgVXYeQXp1eP4g
	 1pyBSKieHi07w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 678C041114;
	Thu, 17 Dec 2026 17:47:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CE2E1836
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 531CE60F6C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ynTmzvVG7yGA for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1D0B60F56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D1D0B60F56
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4DF0EC072B4
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A958C60439;
 Thu, 17 Dec 2026 17:47:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8BA26103C1F4B; Thu, 17 Dec 2026 18:47:16 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-improve_top_makefile_snippet-v2-2-faff3e26391c@bootlin.com>
References: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
In-Reply-To: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 2/5] package/doc-asciidoc.mk: preserve tabs
 in generated doc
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

VGhlIGRvY3VtZW50YXRpb24gY29udGFpbnMgdmFyaW91cyBzYW1wbGVzIChNYWtlZmlsZXMsIENv
bmZpZy5pbiBmaWxlcywKc2NyaXB0cykgbmVlZGluZyBzcGVjaWZpY2FsbHkgdGFicyBmb3IgdGhl
IGluZGVudGF0aW9uLiBXaGVuIGdlbmVyYXRpbmcKdGhlIGRvY3VtZW50YXRpb24sIGFzY2lpZG9j
IHN5c3RlbWF0aWNhbGx5IGV4cGFuZHMgdGhvc2UgdGFicyB0byBzcGFjZXM7CmlmIGEgdXNlciB0
aGVuIGNvcGllcyB0aGUgc2FtcGxlcyBpbnRvIGhpcyBvd24gcHJvamVjdCwgaXQgd2lsbCB0aGVu
CmZhaWwgYW5kIG5lZWQgZml4ZXMgdG8gd29yay4KCk1ha2UgYXNjaWlkb2Mgc3RvcCBleHBhbmRp
bmcgdGFicyBzbyB0aGF0IHNhbXBsZXMgY2FuIGJlIGNvcGllZCBhbmQgdXNlZApkaXJlY3RseSB3
aXRob3V0IG5lZWRpbmcgZml4ZXMuIFRoZSBleHBhbnNpb24gaXMgZGlzYWJsZWQgd2l0aCBgLWEK
dGFic2l6ZT0wYAoKU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90aG9y
ZUBib290bGluLmNvbT4KLS0tCiBwYWNrYWdlL2RvYy1hc2NpaWRvYy5tayB8IDcgKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3BhY2thZ2UvZG9j
LWFzY2lpZG9jLm1rIGIvcGFja2FnZS9kb2MtYXNjaWlkb2MubWsKaW5kZXggZDZlY2QxZTMwZWUz
Li5hMTBjYWI1ZmVjZDQgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvZG9jLWFzY2lpZG9jLm1rCisrKyBi
L3BhY2thZ2UvZG9jLWFzY2lpZG9jLm1rCkBAIC0zNSw2ICszNSwxMCBAQCBHRU5ET0NfWFNMVFBS
T0NfSVNfQlJPS0VOID0gXAogIyBBcHBseSB0aGlzIGNvbmZpZ3VyYXRpb24gdG8gYWxsIGRvY3Vt
ZW50cwogQlJfQVNDSUlET0NfQ09ORiA9IGRvY3MvY29uZi9hc2NpaWRvYy5jb25mCiAKKyMgRGlz
YWJsZSB0YWIgZXhwYW5zaW9uOiB0YWJzIGFyZSBtYW5kYXRvcnkgaW4gc29tZSBsaXN0aW5ncyAo
ZS5nLiBNYWtlZmlsZXMpCisjIGFuZCBtdXN0IGJlIHByZXNlcnZlZCB2ZXJiYXRpbSBpbiB0aGUg
Z2VuZXJhdGVkIGRvY3VtZW50cy4KK0JSX0FTQ0lJRE9DX09QVFMgPSAtYSB0YWJzaXplPTAKKwog
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKICMgQVNDSUlET0NfSU5ORVIgLS0gZ2VuZXJhdGVzIHRo
ZSBtYWtlIHRhcmdldHMgbmVlZGVkIHRvIGJ1aWxkIGEgc3BlY2lmaWMgdHlwZSBvZgogIyAgICAg
ICAgICAgICAgICAgICBhc2NpaWRvYyBkb2N1bWVudGF0aW9uLgpAQCAtNjQsNiArNjgsOSBAQCBh
c2NpaWRvYy1jaGVjay1kZXBlbmRlbmNpZXMtJCg0KToKICQoMSktY2hlY2stZGVwZW5kZW5jaWVz
LSQoNCk6IGFzY2lpZG9jLWNoZWNrLWRlcGVuZGVuY2llcy0kKDQpCiAJJCQoUSkkJChmb3JlYWNo
IGhvb2ssJCQoJCgyKV9DSEVDS19ERVBFTkRFTkNJRVNfJCQoY2FsbCBVUFBFUkNBU0UsJCg0KSlf
SE9PS1MpLCQkKGNhbGwgJCQoaG9vaykpJCQoc2VwKSkKIAorIyBQYXNzIHRoZSBCdWlsZHJvb3Qt
d2lkZSBBc2NpaURvYyBvcHRpb25zIHRvIGFsbCBkb2N1bWVudHMKKyQoMilfJCgzKV9BU0NJSURP
Q19PUFRTICs9ICQkKEJSX0FTQ0lJRE9DX09QVFMpCisKICMgSW5jbHVkZSBCdWlsZHJvb3QncyBB
c2NpaURvYyBjb25maWd1cmF0aW9uIGZpcnN0OgogIyAgLSBnZW5lcmljIGNvbmZpZ3VyYXRpb24s
CiAjICAtIHRoZW4gb3V0cHV0LXNwZWNpZmljIGNvbmZpZ3VyYXRpb24KCi0tIAoyLjU2LjEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBt
YWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJv
b3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
