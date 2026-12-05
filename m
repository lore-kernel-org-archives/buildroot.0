Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C50606A32F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IxUlDSm1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=T5WMw7GA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A99B760642;
	Sat,  5 Dec 2026 09:56:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id asVyyLz8ocpI; Sat,  5 Dec 2026 09:56:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF0AE60663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796464613;
	b=qkQJmes/PHiXhZnYYalNJCqLQ/dbyXNfQzyaoeWwrEbKgmlAdATok1B3a9ariaZQZAh8
	 tWS/hfi+mVhZ2WFePXyYRtINb6/W0JqtBeSAlK+G84t87GmIUBQWel5PFkI73Q4yM8VXe
	 xRlkYORHczoJ1s/b7EeszmbbGHkAEXOjxC0dvr0ajconszibmDXZGSlHsH3qWqcJNn3fT
	 nfwJmXTN0U38hHnGmYfmNhg0vJjAoBcDCvyTee1f9geV6o/RDa8+7uabK6nrYscyFm8c5
	 krK8XG99Q7yHfEpOgzqirYIntqgjod/nfC2IdQD/OpO2A0QYW1UFjI+RyDdlGwz7+9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qtTPxwzoG4J+93+diimv7kMs7bm+BjJS7YAjRAYy9V8=;
	b=KRObSHWPvPTUcK8shAOJQZ6onSm8Z0SDWTu5eRHr+G4BL7NPnat+Vyif8gUncDiGdNIu
	 qwKaoRqtOuvcX0UHGFh0FU4MYCtlE7kbWCyUZRyusnBBk69TWinkU31g1TokYnxuCCR4Z
	 RaL+ybKbfgkVenRvnAVrx8UithZHTf316Q1+mem3DxfOTxZrOGclB/Mbl0g5AeI1SwEHJ
	 Yb41iilddOdaUcq9EGEDXsK0oixNLYjaGN1bevJLajcw1DDO31zuF6DNmE1XdlPxkdNXs
	 Um/1PQqOA/ZIXuFXYVg8uGPpN7rn11As5wwV66qo2fjJKiL0RqxU2dp3OEhC1QalcVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796464613;
	bh=qtTPxwzoG4J+93+diimv7kMs7bm+BjJS7YAjRAYy9V8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IxUlDSm1F7ZNVWvKOCtAT5S/Tpg8FfS9Iv9LvTDWiZsiM9nxSYYbOE1A09UCG9RoE
	 1Xz2FWeXWhZiWftd1+TeQvt4BeUXX5BL2Hwu33OO86IoRfIyRZSSkkiEcK3oT/ZZ6J
	 fOykkWFY34FGvJxU95bLHiaA4clNeIwIxevsgaK/BNN1G4yIydg4tPwf8AO7J6AMiG
	 MiZ+FggmNn19lsyo/9K7soxmSi9zFJSEPQOWvopArfvhoComwvN2n+iV5IGJIvWHyQ
	 EquApW1YGCuFQNFrP5W1SavVJ/YnuWd4osryRFiTSXBIaXebYFCiQ5CF32NPxaBS2T
	 1PE8qbzyQf65A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF0AE60663;
	Sat,  5 Dec 2026 09:56:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CBC02C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:56:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E681B81F76
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KtNb10LldDcZ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C73E081F3F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=T5WMw7GA
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C73E081F3F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:56:50 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=T5WMw7GA1inP9hoi86awzADyACCaJKmEImfuBRg/FXJ0GcHil0Xml3OIho7A2NLe+9s/ouVGTUULMkNssxDByXSt0ddJi37hXKeBFhu2/AFqWkhkmuBVNzo2ghb8yBJYVksOkvukil7WGPdwLpX1ITQRf2l/Z9xTT0dxtxZK34/MMTkMj/TqHjnmlWxUrACIqkYRK1qgejt2rydvLqMBvNNzcfa6q5WJ/uiH6jK2r3am7L1Okvgbz0V11lJCe5ApFn6gpBLjY0Bsz8hzgcp09NFQvdflWJvnN/gcTWfnqF+rAF0In1E3TZ5PZTsQJEuPgt6IPfHCgS7XL/DUwqJMQg==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=o3ssnuu9toNLau0uQgaqn8z0RfCVRxh5z9zTqWKhukM=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1747940323; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 09:56:46 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmVZ-0000000B4oY-3Wbs;
 Sat, 05 Dec 2026 10:56:45 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: =?utf-8?Q?Jos=C3=A9?= Luis Salvador Rufo <salvador.joseluis@gmail.com>
Cc: buildroot@buildroot.org,  Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <20261204085503.1085810-2-salvador.joseluis@gmail.com>
 (=?utf-8?Q?=22Jos=C3=A9?=
 Luis Salvador Rufo"'s message of "Fri, 4 Dec 2026 09:55:04 +0100")
References: <20261204085503.1085810-2-salvador.joseluis@gmail.com>
Date: Sat, 05 Dec 2026 10:56:45 +0100
Message-ID: <87wlpojbj6.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/zfs: bump version to 2.4.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pj4+Pj4gIkpvc8OpIiA9PSBKb3PDqSBMdWlzIFNhbHZhZG9yIFJ1Zm8gPHNhbHZhZG9yLmpvc2Vs
dWlzQGdtYWlsLmNvbT4gd3JpdGVzOgoKID4gVGhpcyByZWxlYXNlIGZpeCB0aGUgYnVpbGQgZXJy
b3JzIHdpdGggdGhlIGtlcm5lbCA3LjMuCiA+IEZvciByZWxlYXNlIG5vdGUsIHNlZToKID4gaHR0
cHM6Ly9naXRodWIuY29tL29wZW56ZnMvemZzL3JlbGVhc2VzL3RhZy96ZnMtMi40LjUKCiA+IFNp
Z25lZC1vZmYtYnk6IEpvc8OpIEx1aXMgU2FsdmFkb3IgUnVmbyA8c2FsdmFkb3Iuam9zZWx1aXNA
Z21haWwuY29tPgoKQ29tbWl0dGVkLCB0aGFua3MuCgotLSAKQnllLCBQZXRlciBLb3JzZ2FhcmQK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290
IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxk
cm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
