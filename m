Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C776606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KE+ycxAt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E998840D97;
	Thu, 24 Dec 2026 10:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M4OMBWQhYLdD; Thu, 24 Dec 2026 10:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1CCFB40D7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109966;
	b=l3Jziym93vDOezEzDnnCcgQqSXy4LpvDHKRTYErBYITQNpLfPUmzhtos9W9+hVEUARe0
	 jDrNRuqvXQtoPEhg/J2HdgceqxSWhYULv6HS/jkTSK+0PlTySgDrAcmeWRv0mEI1SCqyx
	 lNVV9Slx7d7tx8DQEvcfVcrn0S2+iNZHq+AtNy0hAIb6f/RUWQeIoHA2tA1fkHW0+UFTF
	 xmdXilTPRqLKS9Wl/HLaDRTDGk2Gn/FVwTVW5mIGtVd/sAhaLZxndkZU6Jv0bpda1R+cF
	 /qdOmToV3faqbMEqNbz7ZajpSab/EZfvjdL8KZrq5QQZZhFU3yF7xktREKlV/UGvCxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109966;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/T9nYluDQKTzbkARTQdMM7E2F3t1wYyGCtxvzmkfr/o=;
	b=RBz5q+tp+I5vqDKE29ePnrFWYTCWv0DHdpOOVn0xlgiRKm0kUtNGRMwHiFEGPtZi7QCd
	 FzmRW0sT+5ocPKVIRmsrNnrWldiYCy/bz+3X8HIZ39ZJGnjYe+y2tinQqn7H6hgVqzN4x
	 rNdI9L4rZr2P1bCQxniNpoqdaupf1F5rkp6SKjgq/bowgksETej6iL4e2e4jOzLnK2hb4
	 zg2J+XpgKL4ILsWGcT+IJI7MF1B2tINsiSubg7B9pvIvTFrdQE/sn19ibfz2Qd40ZHpSp
	 oLgp6IT61Erdj3NEFOFxWUrVw/hPzBNBOZj3U2+Ad890UP8y6P3qpQKGwiPfsyXxTjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109966;
	bh=/T9nYluDQKTzbkARTQdMM7E2F3t1wYyGCtxvzmkfr/o=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KE+ycxAtknJ0xIkFMOtw0U9zl3cgq2REeQ7D31mkSYpaYwOp+QTH7W1A78PNXynbq
	 gUyMxfkEBmYmnpkDa7GzpY1RbTFc+/hO5b1GhVcHZlhi33d2hOz0IzJVz7+LteHsSQ
	 6TJTJjXYm2lXeBlInXRwf+bCH+IVNY3NobHUeaF00w2X700os6RERhwaX9LBtw8419
	 RadUzr4Tyjl0ohwdNGdjhXP56vErFYc5QpUhD77YjiLh6Pb70XPysxW2mQwdIEU8Jj
	 TuX1qv5zkyP6UnPbNpm8nDm1MFaQ7pS5ATnFEnKvO1prsBcW4NT1xXCXdOSmv3aDs7
	 dwNY4Zdyd/Czw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CCFB40D7C;
	Thu, 24 Dec 2026 10:59:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B172FF21
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9241260C1D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZqDpbRXrA7E for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BA91460C19
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA91460C19
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:17 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso17101875e9.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109955; x=1798714755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7h8GGhpctiKSZkGUb3YxB1HmPJ5gLuqpRsq95kJBLpM=;
 b=oX6rpQxP2aYe8Rl5I3UpYo2KAhFDB7UHx0FmRJQHEd3WHN4b82jCvl4GhKGNogVto1
 tt4vj3zh6Kt4K2b+SXpB0737QMzQHa/74W56ae/a1bvjfGh83JD2OmZvtDQrDpLuKYdL
 iJaT7bB0ZP5eYUx6Q2oGar8m0Lrs0Rn6qjIGm6pLBGrPRwp/2v2l2O74J4zTcTPmm+Hp
 Ugsq8L537BvaFoEYWODHLIXx4OqI+tmV5jTIDXV4MUV/Z6YQVVcLb5zgMPRpszi/b4iN
 znzrjRND+SPLLYCk11kukXuRs5XqbaVHbU1CBJQiBJpTbISz6TUidWM77vCOSBsQ+5Ny
 /o9A==
X-Gm-Message-State: AB4q+uFPg/DJAqAtt8TLg5eRxMzzw3Ff9QMBzfi0TNydyshfKoZYt13Q
 w6YefsXMnqoxamlTvxsjiR8g7SxmWBOWiEeM4aQfpCS1tV+H7QufYVCVMPpzaeQdQ1L/1dqnk0H
 USZtLHbY=
X-Gm-Gg: AZFdTZcfowoZnKIixcpuswOUSm8yLOso2BEZ/gRkGjG4HdWjOd6zGVSR6sM2xGGgxxW
 3QCkRJNqE4uF3l3wMHgSC5b3Xb5+XoH/xOf/byMzZ89N9WEPb3JOasJwaidsZmU1RzQnKfajadt
 LcMjGDpSoibqA04wvDVTF/tJsSPQwRYaO0n/VPV0UGFlTSi92TjR4k2YJi+eNlOaaSyuM5SHb4f
 xVNPIJgh4KJKOmYjrpipYTzQjB086XimfgzI+pTc9lU1+hqKJUg8MqACEWRm1NPneN5Oc8TDsnJ
 4Ms9MlRFaPUo6eR53Mg72yNh2VxdhGmxaUaFtSaHRekfwmBCsvABSqCo6FlKlaHxPDxw8BiYPNQ
 3wa6dfvN1LLvevLOzXNwl75QX9p+I1NoHHJ4Cp56dDIizHa7paDK7pIAVfDpHyyGaFC3cO1caPj
 0/nX/2NNZxCDkYVeBtB66jPs15+90a9m6htoHn1ePYv3VyvfokrywZw6igPaz+DeqqaiVfPZwIW
 omDHQgnwBFSmHh2Eut9sFBiGeBFN9kKFgTXMcJ62AS2k5pDKZrPYlhFW+NkWIGoaRIyV+/9ClVZ
 azQl+RpuZqIvyHS2dryE3LCdqEHdWBzR4zZpbzSE7NNf0fgnNTEA
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bdcf8dc7f9mr111700555e9.25.1798109955470; 
 Thu, 24 Dec 2026 02:59:15 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm395273105e9.15.2026.12.24.02.59.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:15 -0800 (PST)
To: buildroot@buildroot.org,
	Titouan Christophe <titouan.christophe@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:12 +0100
Message-ID: <20261224105914.689896-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221110451.190759-1-titouan.christophe@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH for 2025.02.x] package/php: security bump to
 v8.3.38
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> This fixes the following vulnerabilities:
> - CVE-2026-151113
> - CVE-2026-150630
> - CVE-2024-8928
> - CVE-2026-150739
> - CVE-2026-150387
> - CVE-2026-151070
> - CVE-2026-151083
> - CVE-2026-150691
> - CVE-2026-150690
> - CVE-2026-151112
> - CVE-2026-150728
> - CVE-2026-151055
> - CVE-2026-151056
> - CVE-2026-128988
> - CVE-2026-150185
> 
> See the release notes: https://www.php.net/ChangeLog-8.php#8.3.38
> 
> (alternative to commit 1f2ede05e0f66e49e887aace08afeda1f48468d2)
> Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>

Applied to 2025.02.x. Thanks

> ---
>  package/php/php.hash | 2 +-
>  package/php/php.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/php/php.hash b/package/php/php.hash
> index bb2f6c7026..422592be14 100644
> --- a/package/php/php.hash
> +++ b/package/php/php.hash
> @@ -1,5 +1,5 @@
>  # From https://www.php.net/downloads.php
> -sha256  0237af84478b7a7649d3964153f1b8653d622550b846f56d63062de683fb86bb  php-8.3.37.tar.xz
> +sha256  c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415  php-8.3.38.tar.xz
>  
>  # License file
>  sha256  b42e4df5e50e6ecda1047d503d6d91d71032d09ed1027ba1ef29eed26f890c5a  LICENSE
> diff --git a/package/php/php.mk b/package/php/php.mk
> index 1d8e7d9a19..fbe97db1ea 100644
> --- a/package/php/php.mk
> +++ b/package/php/php.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -PHP_VERSION = 8.3.37
> +PHP_VERSION = 8.3.38
>  PHP_SITE = https://www.php.net/distributions
>  PHP_SOURCE = php-$(PHP_VERSION).tar.xz
>  PHP_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
