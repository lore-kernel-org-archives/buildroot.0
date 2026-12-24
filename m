Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E0D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fABS/6yY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 130B281134;
	Thu, 24 Dec 2026 10:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id st3CzHVrn8bA; Thu, 24 Dec 2026 10:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3230A81135
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109970;
	b=dBp2wahxBeBA3tAkuBmuvswPjyguvRoZyvFewgqbE3F3iy2rPw5JlvmIknrd7D4HCpKg
	 jrBJJGzIMioEDMJTTWuublaEKAbcnXWprmHgF4ezb8SiPmoIaxn6c21SL/Vn49Ca9fsKn
	 p7h3YHwGQEnppM8oZYpuU1Iuzyrl6VvyzRidJ76WIhzMxZ5h4SDe5ylAxRwHkYSahdYcM
	 UkEAG07eeBfrVsJX64w9GOzSlbs3wkfgpcBATfOYbk8X+DGOhbWPdZvKMhcMeojeT+wxN
	 gj9YQKxnjUMCGlMd+WpFTpLklKDBlQleAbgNDtsXG7UavvKHxaOL6oxx2VWsw18DeSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KbZx54H3GWF/Zma0Io4fmnktsmT345uX6klepwsuLF8=;
	b=fDtyb0kmeu/OYN5bBhXT78l8y0pLMvNrTQY3KnT8CvE49iBqC8FfepAs9pxJxOJo4h+G
	 k/w/3G3ZG/71AiHMhu7olCJUd8AtKU5ecb3T5hVfpcLNVZXh+qDTNKGAknXvliKP43OjP
	 Ifq0+pQ0c1QYHPRL2H6pwddUU4dJd77GFcDSgXzA7QmKeafs2wSbO3K2YSXIVmw4d9tzp
	 R2cdpkV7n2UuPeTTB7Hqh4dgqWXRLo54LeU0AwBVl5nXyOniJ/zoxAjcx3s4qxc5tQfxy
	 aoBARAHV4kE5hljNFU0INe5j8Pg3/jge8lAawHCYR6WT/BuxZGDh6sgj9i2NfiS07wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109970;
	bh=KbZx54H3GWF/Zma0Io4fmnktsmT345uX6klepwsuLF8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fABS/6yYjGiZogZwHeExA9UvOM1+dIzSWLvulliUtG0kysiENS9bWer6dqMuEtoKN
	 qOqiqJQsfc7QfZ9sxIptVe+Hjr4/Bgh65QezgSHYPE3dxqtbKs2ooTt7EPSm+lmuSC
	 obFS9R6r8SQladTcwo2Nx+HSsF0nd3qJpPyqXHlZ2bX/krWVC0PrnL8YtEJ/eoMPdM
	 QA6CL+DhasxyQWcrT7/ZRxCW78cRf/TBMk80OmPa8OAnIGGFiFsIdJw6kOBAiBuoyD
	 +QscsUStwwj4pfc9xtOQoFHepQWpdL1Ugu6LtHh6dyGUK0CBJyU9zejyzwaNmi0QR6
	 2ln3DwAP9iO0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3230A81135;
	Thu, 24 Dec 2026 10:59:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98470D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A4AE81135
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lfb7isP53ebK for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7400281134
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7400281134
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso1839230f8f.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109961; x=1798714761;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NVPSgWUwxBfoS+DOGj9xO3v0IIMkFTzyMagWQ55LHew=;
 b=J1GVpRCHQt9zoBGvdUP5ar5jwpTUb4fme2QLGrRPOMCdBwgfKcr5I8QcwQ5N6WyeG7
 Iy5RsMkjCSeLqKZj/VWJlHx/Bww0Mk+tktbR/zwjKuWPqE9yQCK/w/0NaNx1KrnQ2sRK
 sIulS7cBh7+NPMpVR0KEroETJ2XvKV1ld0pQrxEhf0QexFtnRsXBDQV6bqyts+/l49/9
 WsN3FWCXgiyOHQmjC1e23/tZqjHFsychRfRakDicnJL/EhS/7pxeyP0cE1a/6qBrAu66
 JKzFMJmfzxG8SKCOKYSMQ7TscFVuqRz/oMZShhNnwdgbddGbP3oE6XXjbPCaFfRU4zCu
 8KxA==
X-Gm-Message-State: AB4q+uExnqXA45pB1i1IxgeFvwZnWIzjejuijRJY3wsk1QX+q2K6fwPc
 SjadTDjrrAobylHOg08GCQK6bpThtmbQpRNUey3VlFZsmTl/uUJ0eurT/3pU8Gvfg/aKdCKAdvn
 8Lu8dPJ4=
X-Gm-Gg: AZFdTZeE6jytUKTpgO3WTFjOq+TbMyvM3C7yfutaxgp5TJWy+pyOr9r2aaGbPTZd979
 ej5OAvRR5DgBq7eGejwZRaGHxunL4J8lqfcDv/HTa+HrcYjBjbooNS7I4asbGfdw/sQTCaqd0tA
 VjlPzfpHRMyohh62Cr8rQLeVvarq3U6+IykSXykbmzij5s7eOmF71bbfN22Zt8NWSs2NFvKhv9W
 eGwAGsWNfED6q+lexhN5ZnrbX78oXYUPHjHXQMQJKJBZXmhB33GWCV6FhK2M7r3imPP0dT5yYJw
 CAqnQrxLNDiAmRtBZcIZViHwcofFK/H23bo5mDjnPr77sZXhatbZ2REJcGi2siWf2NWkUfEyUy2
 JiLTEWZ5U9qrhO6P6KFcEHY1uT32qF/DEh2RaNKh1bedO1JtFIXLIO1c3madiRneuDFT61ajeiW
 UUhrCYI1MzvhisIm7oZwZ9bDmy2GliRG089E4iUuqtKyLqp3CCYoePKnPwwTkAxoUqozXnHdReg
 ODyzojI2nqkCRaG55tVb+Sx9Vr88Pd13c7rzeBQMjGaG2SrcEeY238c86calmrJd7ySjR2elYnJ
 1uoQG9KN4mfMfsTdpBsvcFEX29EI2DIsmytHqchxl7bNxGcwYlsLaw==
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id
 ffacd0b85a97d-4eff7c2a2bdmr14557141f8f.26.1798109961249; 
 Thu, 24 Dec 2026 02:59:21 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm34780398f8f.49.2026.12.24.02.59.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:20 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:18 +0100
Message-ID: <20261224105920.689949-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221170538.2149831-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/vim: security bump to version
 9.2.1563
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
> It fixes the following vulnerabilities:
> 
> - CVE-2026-154491 / GHSA-hrrc-wp6p-3mc7 (fixed in 9.2.1540)
> - CVE-2026-155334 / GHSA-2x85-p3fc-4wmv (fixed in 9.2.1541)
> - CVE-2026-155335 / GHSA-f3v7-jmv2-27hx (fixed in 9.2.1542)
> - CVE-2026-155336 / GHSA-p5j4-cw3q-3rm2 (fixed in 9.2.1543)
> - CVE-2026-155337 / GHSA-32ch-fj3c-5m5h (fixed in 9.2.1544)
> - CVE-2026-155333 / GHSA-vm8h-xq7x-9f6x (fixed in 9.2.1545)
> 
> See: https://github.com/vim/vim/security/advisories
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/vim/vim.hash | 2 +-
>  package/vim/vim.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/vim/vim.hash b/package/vim/vim.hash
> index 8f5059dc2b..f3a6dd0e35 100644
> --- a/package/vim/vim.hash
> +++ b/package/vim/vim.hash
> @@ -1,5 +1,5 @@
>  # Locally computed
>  
> -sha256  09da98db231b37235f0f87c275d6dab18912c681e96848c56564374eb56ca6b0  vim-9.2.1536.tar.gz
> +sha256  9e404c8faa78fbdce286c812ab5c39218d165ee06a744b8db7f37f776716a3d9  vim-9.2.1563.tar.gz
>  sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
>  sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
> diff --git a/package/vim/vim.mk b/package/vim/vim.mk
> index 17d6b4d5a1..4204de835a 100644
> --- a/package/vim/vim.mk
> +++ b/package/vim/vim.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -VIM_VERSION = 9.2.1536
> +VIM_VERSION = 9.2.1563
>  VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
>  VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
>  VIM_SUBDIR = src
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
