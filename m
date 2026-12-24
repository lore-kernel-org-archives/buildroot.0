Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84519606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sUnkW5xY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6094960BBC;
	Thu, 24 Dec 2026 10:58:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2QDb0VRUPLUg; Thu, 24 Dec 2026 10:58:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7EA1C60BF7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109921;
	b=MCoNg1bIRpDCxy3Ybqy6RsjoyzqdvnfLYcB5grZqsRsYrE/yvs0YI/ITg2oUcMaw0IhH
	 IJJ8KaERru98VRlT8tP5/puJOzdi9yAxWHhGqpWA8ViVQN/VuHcuoSIDVhixKyUjfU+2f
	 O3mktyxteR7CVEmZw+VzbPWtf84GGdf4ylyY/N9ajBeik4C10KN8wEwf9TNfBFBEuOrdu
	 MmttPCoVkSyllmf4eGbHgBpay4asde7cGvBTU5zlSDZh28Z900+EPbu2BFix8ywJeorPN
	 YhZ8YoJfAEAXlbDPwJboyuHDDuRmKLmn4OYgajkXZHZioS6ujnq1r5vH27p09lR6fNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8kmEfWIJbiLQEaZxk5zDC3/2Bkeb361J93Ldsi6iSfw=;
	b=Kik2Vn8RhOad4ALAJRBUvCdG9X0YGqyQS6hHMhMSAFB9MdwwYvFZBfz/lW6Xe0vUfgy1
	 N495Gvtt2CzuEFnYGLyUwnHqBMJ7l0JwXYNhBFANbDFy+I4EMBQzffN6vwDh5BY7v6cwH
	 Nu+ezlB/n2o5BZ+gXedu/IVUHTV+jxgsoXdn25Z35yA+FrxAThrbR6f4tFKpHufuFkGtL
	 JJDlmr7QFl0aHv5qMZOgcdf/kHuT7oUNKGUY7+w8mR/o23Zuh/ZBr21i9sZfrtoiaN347
	 HGhigFc8w5vvy4FvKCk8CbuyRqDlnkY3IygO98hRkCdzXPCYQpoq3ckxyBp1V3WLdcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109921;
	bh=8kmEfWIJbiLQEaZxk5zDC3/2Bkeb361J93Ldsi6iSfw=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sUnkW5xYHetTkYIm/a9He7mC1HNdJp6dLSLh+58ZPJEPmLmaNhc1Zku6v+V2omnPT
	 KDZqEq0jB/1T5D++gr1GjfnPcccnjrcayLvuWFvbFAnE947RsHZGS9uYDzyn6dEAC8
	 jThaY0uuQX4Tmg6LFuxjzOHpcfoWOdH5YdyEjrpE8QVciLS9qmq+zi4veBO6ZQY5oY
	 Fd6Ti90xabeSKqkd1gxA0p7/0d90cjEwJDmPdxBBwzjpiZbdAVKAkro87hG5D2Vkbg
	 BeIFkoOw5uuQETynqUXjVpobu9LCLT2hiR52m71t9CJ+d5KFj3IY5oIemlnM7J68+t
	 Izh8v0ZoZhQAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7EA1C60BF7;
	Thu, 24 Dec 2026 10:58:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1159FD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBB55811B5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LASZm6WBPg7s for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C368B8116E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C368B8116E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:35 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so25223155e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109914; x=1798714714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Wa/fntrfWk094bIa1PvSN9GcCTRwjikeahzIGAQPV8=;
 b=BYLkvw2YpEAqM0LsxDN2OGme5CnKKpdSYVOr4Bx8iIHMkBokd/JxeyS1No9ckjFHAk
 llk2RAtKwOZMikuk6rWho4v90kXueRzH/Q6zp5JkvwNF8aUTJxffiqLXNMumdchz9b1v
 DeDwBftooZZif+EE4f8qlDt3Q3iyu3EA8ZAtkArywJ4uhAWl8pS0SkKLh73LvtjWzu/B
 9HqRREeQSoUCrWsbh22x89wORkL2nTbLVJAtAYhQ8yYAc/jz5MPxiEu5XFehbe31zA3G
 vMJ+o6pQX9+iOlYAFQRWX3WP/EatbmR+Hi3WtUQovuMsHH3U74Yv+TV0KEKoHVbhjlc2
 TycA==
X-Gm-Message-State: AB4q+uH3/cQW+dYLFMR9lm/OieS5hRjV5iH65SPRGlbkAJTrWx+pSn2x
 QdIQEVTbg9G8KzevYZUccgXXZ+puMfRXmyA905XeUxoFvfyHZEJAX1tammJzkuP/OMxYg5flh9o
 a9veldcI=
X-Gm-Gg: AZFdTZdgDxfxP2hidYCif423+OO+j27tahVWfIhVHClFVXkpi2UpI3SNdMeu4D5mzRU
 dYcZ9udveIVJQkKYqw5jdvb6hcNq1eJnRLVMhWIAt9SMhrsUQ0dAkSKt3O/H1QKg6XaWb8YRxRh
 jZf0DFOn8l+agOLj77LE9Qa9S8saM2tk8/PDIwi/O3EMqkE9zAJnAD893Whq8wrEKs5X7IXcq7J
 +7w4uc3Y34wwC/bimVzauT+ns4AukLQmeqHGdlJLT5TTPgTVxYuSOSZt4os/+6uXNOOwTB9hb1p
 evnGAD4TD2TDjVm8ZpgyIOKcuqY5b1iQTwrR+LTwbGScfMS5CkUnS/o+qssa4NzLMn2SgY/HNtl
 DXn+AC8J738rd/d8jJkiJ3W4Curu8CYLDN6fm+jVdL1krLFGBUZ2V7owpuPMx7+EKlwScA9y2zU
 ekARJwSpGnqyU5uIbTZ0yAxpnck+NgkjWvGD7qy6EZwel6GVEBgf8l5QjLlS8XdX9QKXE7H1Kej
 HIgL044+uT9n1AgaTFJdmmiF8+Nk/r/54Dry/7hBdpAk/is3+buHW1Xmj0mOGJUbCUqS9Mdgnuv
 8ctXdjy29jdd3rVgMLntUYwLXzVLgyMIPMaFpoP+3yBGxr7qrz6RiG3Nq1mU+VjbA2tgNfCfhw=
 =
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdcf8abc58mr151067255e9.14.1798109913728; 
 Thu, 24 Dec 2026 02:58:33 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm16910656f8f.15.2026.12.24.02.58.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:33 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:30 +0100
Message-ID: <20261224105832.688227-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214173542.902600-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/git: security bump to version 2.54.1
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes the following security issues:
> 
> CVE-2026-111760: Recursive clones are susceptible to Remote Code Execution
> https://github.com/git/git/security/advisories/GHSA-vp2w-7xxj-jvxr
> 
> CVE-2026-113408: Path traversal in Git allows writing to arbitrary file via
> cloning and committing to bad repository
> https://gitlab.com/gitlab-org/git/-/work_items/809
> 
> CVE-2026-114467: Out-of-bounds write possible in Git when git-merge(1) used
> on tag with more than two GPG signatures
> https://gitlab.com/gitlab-org/git/-/work_items/810
> 
> CVE-2026-114469: Out-of-bounds read can crash git-apply(1) when binary patch
> inflates to very large size
> https://gitlab.com/gitlab-org/git/-/work_items/811
> 
> CVE-2026-105437: Heap corruption during large merges
> https://gitlab.com/gitlab-org/git/-/work_items/814
> 
> CVE-2026-114466: Arbitrary data can be read or written through
> git-fast-import(1) and git-fast-export(1) features not marked unsafe
> https://gitlab.com/gitlab-org/git/-/work_items/812
> 
> For details, see the Github writeup:
> https://blog.github.com/open-source/git/git-security-vulnerabilities-announced-7/
> 
> Release notes:
> https://lore.kernel.org/git/xmqqh5hosgw5.fsf@gitster.g/
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/git/git.hash | 2 +-
>  package/git/git.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/git/git.hash b/package/git/git.hash
> index 0b927e5989..5bb03a8aad 100644
> --- a/package/git/git.hash
> +++ b/package/git/git.hash
> @@ -1,5 +1,5 @@
>  # From: https://www.kernel.org/pub/software/scm/git/sha256sums.asc
> -sha256  f689162364c10de79ef89aa8dbf48731eb057e34edbbd20aca510ce0154681a3  git-2.54.0.tar.xz
> +sha256  ca988eb9af7d8770339df7cdc38106fec8244664ff886840767cb9be3ef0e16c  git-2.54.1.tar.xz
>  # Locally calculated
>  sha256  5b2198d1645f767585e8a88ac0499b04472164c0d2da22e75ecf97ef443ab32e  COPYING
>  sha256  1922f45d2c49e390032c9c0ba6d7cac904087f7cec51af30c2b2ad022ce0e76a  LGPL-2.1
> diff --git a/package/git/git.mk b/package/git/git.mk
> index 10ef081223..e027fd017e 100644
> --- a/package/git/git.mk
> +++ b/package/git/git.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -GIT_VERSION = 2.54.0
> +GIT_VERSION = 2.54.1
>  GIT_SOURCE = git-$(GIT_VERSION).tar.xz
>  GIT_SITE = $(BR2_KERNEL_MIRROR)/software/scm/git
>  GIT_LICENSE = GPL-2.0, LGPL-2.1+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
