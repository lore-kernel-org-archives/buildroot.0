Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3FE606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sl9VxbqB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AM5aIA8H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E78B860B25;
	Tue, 22 Dec 2026 18:55:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P9Dm1IjIUwHu; Tue, 22 Dec 2026 18:55:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AAB4260B15
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965724;
	b=n7zEonlyQX9MIgnkduvekpbmGKtENEDG6c2g31XGE3KyN9S71tF6z9BHt8GFjG2tbe17
	 /CAmtGtVBbGEc3xSGv6a3tGR3H50rVn12+6BkaNquJiY3c5X8a/565sm0wPe8ATMBxr4W
	 nGXqeH9rj8/kz8Moz/5Ye3XaEZDSWS6RpzbrCzqDT9oVgRIWLktsnz3hBPZHPNmm5v1jC
	 HVOGnCS1TtvZZVwZS+xK9hRkgqanaSO8N6uog/50rt0GfjDCu8lOeJ/AdmEp1UKYZh+Yu
	 f4W0Yv34MuvvezBpCCSMhhVjJxuzByHaS9VvmkrRpmZ5ENiy5GjMkpuqX/yWT9V8xqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=smK9/af256+Mtau7OCkcW52jrpJp5icbgt32gN6PPEc=;
	b=sZ/BYSwtr8xMyaj2N7mR2cdU09xia3baMMjj3TvAvA7c3vXc85WyszB0NnOG3zvqFlEG
	 RSe7hFmyKUI+Rgz2G9g+FqjUMVnfgi3yuWt/3DiZapWlUUvjm/AIhCpGbRDTwMbGOQtU1
	 kqe5W3u65bnJSFnmye7FYwvuEbwzcvr2rOJeuly0jQHOSKu8DCKp6q94jEUMgVOOLGPBe
	 WHQq58yz3BfpmF6D/hS3IL7nO/lPpDJn/qeGQ4oCs/LMKXzbm6ZKl9IYV/IA5MkyW3Kc8
	 pLiu9XQFTiRL4jnMv5c1M3tsFkNBv/Z8tXGx5f4uQIE04XZd+V0vU26IJXwizCqHSmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965724;
	bh=smK9/af256+Mtau7OCkcW52jrpJp5icbgt32gN6PPEc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sl9VxbqB7FniiirZ7vbcaoUdY7ZTNgJeawXpG/VSi/PrbEh3uBwoQyXj1q08p3BPf
	 O3WkkfnvvVjLVwLx8AB9ZSDkCldXpK4Tr7lZtXRvvuasHNry6xL9RbAR10dIUheIwO
	 CWn0MXkjRTpENsBW3wg3UNhuvu/i5wsIA7t0tmWU/PG45qjJCk5cmpr3wiRWmeTyak
	 KuoTTbkVDNtxfz5dORe1FSrzp68yQQjVexPRKEP2ynqNJy6NFNtcx13U/b7QnjUd6M
	 V9nZ6JXG11cynmc61fxSndknB/iH7av5vcOUGhxzALw6ITYgn3dSo+dYMTbRL+l6Tj
	 RIKYoV8GqZ78w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAB4260B15;
	Tue, 22 Dec 2026 18:55:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C21FD352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BF34C40674
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YU1RPiX6CCQY for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:55:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC5BC40655
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AM5aIA8H
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC5BC40655
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g513xAewv83fQg514xTat8; Tue, 22 Dec 2026 19:55:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965718; bh=1oIq/jH3kI7/7H8+8SwmSNns5/JP9kDgaCZ4rxkuejc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=AM5aIA8HaPwYwP9dkk51FMSWC9tDsiRu7vxOOlRXVFsxSvS50uFAxG8gu2nnWoyK0
 9iQo9eZ3hm2RJlesCC9SoogXtc/KKVHEvT1UljiwkHx8odKxQaHN8Hp0W0xPbHhfy/
 orqDpt00XjBWBdeKqKyHERV4wU8U1g/sDD4YqdXwTFJHExsNRTOcGKqEAQs56b+gFk
 ndLacrF1ABWcf9dA0c1+zBpkJze8rMWYfQCwUezwx4YB7EXVBCE98DFGsuig/zZ9DD
 X8v/O+66EhVKTnG5nGCificRrZRMXudsCuUQ16TsYqWXJpVhaaq8F9+Aa4/rRThdc/
 JkMNXNOaKxWzg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: fl@n621.de
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:55:17 +0100
Message-ID: <179796563188.3605261.12451843060991285622@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260416225157.25398-2-fl@n621.de>
References: <20260416225157.25398-1-fl@n621.de>
 <20260416225157.25398-2-fl@n621.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCQzzRqJI20bYP3LF76TPCILEmekO3ewI9sFSei/ikdBQOFiwJhXz6r2DuhK9K2b+LWKZFE/VD/3fdIVGVfJvVGH5NCBgkmz9rmxOrFwhnVjORM1vLIA
 kt+2eva+D8cMY2RK8IDWXh0MwnDM69dApPqKZvbDOM6sE3tBf8oh7IBMDG+WKZSbjHjTJ6v/frRZucNsFllg0uQ4kKHWNbol4tcjQmwzp/sf7R85MLR5LVJd
 MEkp8G8/lwzPRxzV3KWrDw==
Subject: Re: [Buildroot] [PATCH 2/2] package/libnfs: link with -latomic if
 needed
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmxvcmlhbiwKCj4gK2lmZXEgKCQoQlIyX1RPT0xDSEFJTl9IQVNfTElCQVRPTUlDKSx5KQo+
ICtMSUJORlNfQ09ORl9FTlYgKz0gTElCUz0tbGF0b21pYwo+ICtlbmRpZgoKSSByZXByb2R1Y2Vk
IHRoZSBsaW5rIGZhaWx1cmUgd2l0aCBsaWJuZnMgNy4wLjEgb24gU1BBUkMgdUNsaWJjLiBUaGUK
dW5yZXNvbHZlZCByZWZlcmVuY2VzIGluY2x1ZGVkIF9fYXRvbWljX2ZldGNoX2FkZF80IGFuZApf
X2F0b21pY19mZXRjaF9zdWJfNC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYnVpbGQgcGFzc2VkIGFu
ZCByZWFkZWxmCnNob3dlZCBsaWJhdG9taWMuc28uMSBpbiB0aGUgc2hhcmVkIGxpYnJhcnnigJlz
IERUX05FRURFRCBlbnRyaWVzLgoKUmV2aWV3ZWQtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8u
YmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPgpUZXN0ZWQtYnk6IEdpdWxpbyBCZW5ldHRp
IDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPgoKQmVzdCByZWdhcmRzCkdp
dWxpbwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWls
ZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMu
YnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
