Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1E9606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OCNF36DV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aNBoiZSB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39CEB608F0;
	Tue, 22 Dec 2026 17:46:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zBvy194hlhjX; Tue, 22 Dec 2026 17:46:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CF4560A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961572;
	b=UfwVae8jd2vpfZUx7cJK5ZDfvkEYZZDFNqrAQbCpobWxAUapHr9bDxOMJMUt9wv0ypaX
	 P7qJAwimgfpXkjZX07CxNbGYmDJTXg0pZhwiWayQo7zYG+8fRgHZtCwpqXpZcAHgzLC8q
	 9ebOmauZ6KsP8W2MmWUuFNkw8BZITbqGCjtA7SYRIGaZz4d7iLI8nKvWuMI4131P+whXa
	 6QFGJ+nujablLrPq88eyblm7cJ0MQrb0CeNHB/I8nIm+xz0/hXBQuZKZ5w+OKw9JtiLRf
	 EbIP7bFwOWkswOdTOdw5qN2SXpJ5kAM/9UQ1RTRGZq1/3W1hPQgGyaZ1KWGTBiRnUbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sVV6tXv9+oyBPXegEoKMFT8sv+fimBDNinVj9J89q3I=;
	b=HNk6b2NxEu7DK4TwUW77Vgw62ft3lVpJAs0D/dv1GzS57gP6BxTYE5mmhmlw/388lYk0
	 MCQXfdNC2aX2xGhawcymmgqE3Zil6CeDG+3RlHAC+12hQIdu9/ZDvXUL+RBa6S+RE97aj
	 TOzvQbUy6B70u54OHQW0K0Ec7DQLuaBaoPQ1pYvK140kCNWap9nLVPFcPU/BG1/OH7n57
	 7OLacp6YR56ms3aweNrowM//qI7z8TobOnLuQvW2+omUc5lYJWO0tBndc81unicQXmF5k
	 pLKsOOlL2eRt7Emyik926ZZFlHurxbGuVf2+nLnvFi0KXPAGDj5vUpFb5SbeOX1Efug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aNBoiZSB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961572;
	bh=sVV6tXv9+oyBPXegEoKMFT8sv+fimBDNinVj9J89q3I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OCNF36DVlEIZabkU0TgM1JYBlDXuNstQWXsAf1F9wZ12SHphQGB1ZA6bWYqZFAGB7
	 Qox+wOZaWZYCmhOWdztJxzzxoLcMipS/24eU7+m8TntAhNGW4CzQu3fWmGuzt02DOT
	 xGp4HSmYtrMby5AQ3JO0aSMsg63ZLa5Xfg6aREWnRSLcO8XKhTvGkqahfoZ8rnpKHQ
	 J7MZF/gvivTgo3kDXy6ZSsPMETi+dU24kIUDE7jdv4HmJVYCRKD2ilFJB43nTBaBw+
	 mGQ7IkLtxI3dLXemRQf8KYaT6ezokr/ErveCHSAPsnwJuGAv7veZ3YmQWPryLuxiMJ
	 zJg2DN0dBmawA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CF4560A8A;
	Tue, 22 Dec 2026 17:46:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DC02352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7E2F0608D2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TkY-XS5Jdas for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8689D60816
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aNBoiZSB
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8689D60816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3w7xQInmW4Wdg3w8xeFhR; Tue, 22 Dec 2026 18:46:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961568; bh=/bOubR1eAKaeaJrX2OkIhiFOQCN9zr9HIQUERhoEAT0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=aNBoiZSBA0ulU+4eqfYeZmtT5c2l8hXDrl/kfn+mHZ4bzf6kwl+p8ICRmlX832WcC
 0s3LTAs0ueVLtEpKl9ipTv7kYrpggl9BypH9yf8gQ5RoVqpAFNsmMHR0gTeL9AOzZt
 0E62hVCXA+CfPHdqFiufk7lYO2m0+jgDslcceWavQnjXwXZVk361/Bv3BwVSS11BB3
 PyP0ghRcFURFZNj8TmMpJVsWI6Jb8jNXD/4Y1QTW7uNaVNv45L0EFgMCi5A+5fFkge
 ecIEP4Tz79z2XipiHzCb6t8wbIV7yzUWrUaue37QbIY6Xz151KwqrhwotW4p239qq3
 WKu98N69mTiAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:07 +0100
Message-ID: <179796149666.934420.10851696624237851639@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104084006.1431-1-yegorslists@googlemail.com>
References: <20261104084006.1431-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKrVP1be6ppfJsqDvGp0o60N0gyfmKMU+4NbCY/+XengCgi3pgjCJjuYGKlMORewTl8adaINGaI34wDcGiabglxAawwDHxnEc1oe1FF9xtvmDFoAB1bl
 RLRJCFdJ+uZB55Tu/LwiBclVolAclH842HyX0RSofeAU1W8ZQtfinQ/aJee9HzZmH4kP2a3FrbBXydpxWVbMyxSPcNqhDBKinJ+AcrpPv8nDYQgwKkC7wA+k
 Q8xrps76lTu1DkVmYjA+0vJwfnaaJz7SddrApzMxJRkRr70JNfo5S+i4FCSavfpW0cy0kobO5AToykq2qu2nRw==
Subject: Re: [Buildroot] [PATCH] package/open62541: fix OpenSSL build
 without CHACHA
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +	select BR2_PACKAGE_LIBOPENSSL_ENABLE_CHACHA

I started with OpenSSL encryption selected for open62541 and
BR2_PACKAGE_LIBOPENSSL_ENABLE_CHACHA explicitly disabled. After
olddefconfig, the OpenSSL choice selected ChaCha as intended. open62541
v1.5.10 built successfully on AArch64 glibc. The select is correctly
scoped to the OpenSSL choice.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
