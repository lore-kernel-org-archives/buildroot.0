Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13CA606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nWFc039k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBEC160AFF;
	Wed, 23 Dec 2026 13:03:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Kk7bzlb7aIu; Wed, 23 Dec 2026 13:03:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 035A9608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798031010;
	b=iFYrdx8SjPc/Ca7JYXw1B9uRsTuIty+6RDF5/i3wWo7faUW198CjrCkoiAfJULUf6OY3
	 EUnnRbPB+aMXYKg9l9qclrBON11PV/F76IVVZKblYExSQB5H0g2f2RXoPgk2KrE8Gcd+F
	 af915wJsbO0qe/kRbmAowyqOwHWnpymqDX9S6cGa5cOEsRLJHrgMXdfJNuDJUexZsM8Bp
	 GjD1oJ1KTfegHuNUGhfa1+JEQr0acUC8k89uUoM1VZ9emnULv3qq8YqYEICnCCmwz9bv7
	 630jK0XJjUiZfsdWt3lLzKCNh1/v59f2IfbNdFGfJ+bBFeAOzUe9iF5DEaJnifraNQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798031010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UTnX6FBNuDrVzG7Qgkww8w2Gff3G1Iu9pXx/yYu3C6c=;
	b=HpkFTzyJEtBqCDVLUwMO5Pfc76pFPg5JA1RFmxrGKb+TQ8Gz7NRhPvHcgGVH6DT8ntOG
	 fNeYvjIeypcmtuuBK1INQDslduVg5RgWqt4wKDIki4eBXuwyVJja2zsa5nVSTiQFan0nZ
	 qSemqkbeAdt+OF0jx59qrA/ocKq+xjbXwH7MjVAZ5s2uUc6+QeqI5+lgjqlbn2wI2Lrdl
	 fNsij+o00V5THi1Z+wH+4Ag6+EfI+UBjQDJtFjdVPsmwTHxYed3gdf3gHPkT+MboTFcy7
	 TAE3gTqgXVEJ3vcvyNShBz/ZOEvnksPpuaQ4GTB5KLfGxLWHKJSQ1KhtDiljwEHo51A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798031010;
	bh=UTnX6FBNuDrVzG7Qgkww8w2Gff3G1Iu9pXx/yYu3C6c=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=nWFc039k/k/hgvFq9wZlsmYgyzXl+hkmc8QlL78CDHCnAIcJSXIvY7hT0Ij8Opksk
	 Q1qAwU+mM5db/CtiH1CfGYy1BgOXfLTtiTaKA8Y5ltsFlh6EflpSe+/eOa17Xn2jeN
	 CA6IHf6myemqIaP4A2IBvukW8/XSGzt4BqQisBkDmFcM8n1PwbFryiLSUUoSb96JV3
	 vgXuF/UqCVC9dS12kga8+jwBMaus6zTkacI99cyvsiLmPgDuI7SpoaVbwoyAWcDVkr
	 r1P74bCJs9T+eWOxQj6IhhUv8VAIZN0T9RV6M0v8VE2GCM2xj2baljL7LvCRwHUlQu
	 C1SQ+o/4gMJzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 035A9608D2;
	Wed, 23 Dec 2026 13:03:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D5DC1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:03:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1EDB6402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QAnlQ0JD_gcL for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 13:03:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EBF2A40198
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EBF2A40198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:03:27 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6d0388e5a53so2864081a12.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 05:03:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798031005; x=1798635805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g0lC5/rFmpBxeW3e/yV6p2EWb7ioFbVzY6fsWD5opos=;
 b=cZtAi2tVi6Vc8QNv34a605KdMTlj4c8Mb23xg3Ojg9ANTHQW9F3cBFUSZdZCeP1T/A
 HKSEIg7PcWpWBrKcVt9mTQAe/tn15ZEgiGm8QKbjn6+DHKZIPZZR7/nI+fjSzoYfu0FH
 hEtNnkYwejbC0g4FF+M1c5/x2esYj3H0dvAPl7wmprqFljdx5akJKlxXTEYrpQDURmLk
 p25YgelTtNA45SSlDKacfqsIdJikraL3fBjttIsoH61EH11ajkUEk17Jhjcp0s4lidei
 jlt3LTUNetk1wIaY7fa+kamVGFiHnlL21AdBx7sAVw/YPZ6yMR+ZYJb+jLzZ6Zw6EKtV
 +eHg==
X-Forwarded-Encrypted: i=1;
 AL+hErFeUyFB9WWqJP2M6YtMNS7qYbdWhd0nPDjXl+aREuVPJA2DuoTlr3Li7tU741JPtupKmnhVO34GLjk=@buildroot.org
X-Gm-Message-State: AB4q+uEKqsIE7x4hMiwj6kXJIhAt76MqeTBGg7Kyd7UC6hsaee1AUAQn
 vIkrDobFYVA7KbQCz/smKf8nzK0amC6AC349S07DbN6VShZCKL19kYof
X-Gm-Gg: AZFdTZeJ9qoll/82hYrkzjRovUPYdUq2APLvUij9fyinXMgRmimiHRTfTBPyeMofPED
 aKA7BeBvbL4/eBF4H8R0YbIMa/B6AOEGFRnC7TbQl7KrJeJFhLS0iN0CkY5Gpp/uviZBnuPl/SW
 HFEt2VXa2Do83ywulOi89nnb3vyEP7IKWfGV7f6yL3nqDHKPMpe/ff81QpwcoLTUO5wDyThjIXG
 fotq32O4BtHfMergtXKjlk9JWMbi4YX9zlcoZjkBtjWILscFNVDH+nxJAtzztCCBV02qjoc6+Dl
 FLAIP00LkqJeiY66Cnj9Cci/QEbUOOUQP5iqk7mKMTqeDtSPPIoVq1jt+0Oh9rzE/RUBCY/Rx9p
 gbRbX3pl+PtvuqQdPoDB/0jSqtVgyo0lqvpizIlGHnG2mCBcri2Ar3SEfE6iikEnuIZOGGlsfw6
 +f7wzhTo6WAB6DEbiQfCiNsg88XC0EAgslR2rWrHX178Hap43udhN1opAP8JEjefv7nbkXIKmb6
 Y6vlv0dS2bG/korhUKUXQKJ9MlTHnDd0uSWagCXYgVO4Z19UlcUeFphAu8nM4Zm/uYwutLbddUZ
 ER/EsdVwAK9XxDvgS9D4ExQYMmdfFvkOyv2M0lhYTxNALzP82rdT90gf1YlCjYe4hvcpjAfExMY
 01+/sPmxUSghkosB8vuSCv0Q4TOK/pQ==
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id
 4fb4d7f45d1cf-6d2fed38241mr3574880a12.7.1798031004424; 
 Wed, 23 Dec 2026 05:03:24 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44fdbd9csm3527581a12.33.2026.12.23.05.03.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 05:03:23 -0800 (PST)
To: Pavel Bozhko <pavelboshko@gmail.com>
Date: Wed, 23 Dec 2026 14:03:23 +0100
Message-Id: <20261223130323.815153-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223101445.87611-1-pavelboshko@gmail.com>
References: <20261223101445.87611-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pavel,

On Wed, Dec 23, 2026 at 11:14 AM Pavel Bozhko <pavelboshko@gmail.com> wrote:
>
> CPCd is the Silicon Labs co-processor communication daemon. It lets
> several protocol stacks share one UART, SPI or SDIO link to a
> secondary processor, and installs the cpcd daemon together with
> libcpc.

Thanks for v2, all three v1 points are addressed. test-pkg now passes
on br-arm-basic and bootlin-x86-i686-musl (the former SSP failures) and
on the default toolchains with and without mbedtls; the only failure
left is the mbedtls 3.6.7 one on aarch64-glibc-old. check-package is
clean.

> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
[...]
> +Upstream: https://github.com/SiliconLabsSoftware/cpc-daemon

The Upstream: tag needs to point to the upstream commit or submission
(PR, mail), or be "N/A, <reason>"; the project URL isn't enough.
Silicon Labs doesn't merge external PRs directly, but they do review
them and fold the changes into the next release, so a PR link would do.

Also, please generate the patch with git format-patch from a clone of
cpc-daemon at v4.9.1: the hunk header says line 72 while the flag is on
line 75 in 4.9.1, so it only applies with an offset.

> +$(eval $(cmake-package))

CMakeLists.txt calls get_git_head_revision() with
ALLOW_LOOKING_ABOVE_CMAKE_SOURCE_DIR, so when output/ is inside a
Buildroot git checkout, cpcd picks up Buildroot's HEAD and prints it as
its own "Git commit" (main.c, cpcd --version). I checked this by
configuring the 4.9.1 tarball inside a git repository. Dropping that
argument (could go into the same patch/PR) makes it report
GITDIR-NOTFOUND instead, which is also what you get today when the
build directory is outside any git repository.

> Changes v1 -> v2 (suggested by Yegor Yefremov):
[...]
>  - make mbedtls optional instead of select'ing it, driving the upstream
>    ENABLE_ENCRYPTION option accordingly (fixes build against mbedtls 4.x)

Minor: this only avoids the 4.x failure when mbedtls isn't enabled;
with mbedtls 4.x and encryption on it still fails until upstream gains
PSA support (I proposed that in
https://github.com/SiliconLabsSoftware/cpc-daemon/pull/19). Fine for
now, as Buildroot ships 3.6.7.

(Review drafted with help from Claude.)

Regards,
Yegor
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
