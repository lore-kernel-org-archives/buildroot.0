Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE121606A332
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VuTLjz0U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D2D4407C4;
	Fri,  4 Dec 2026 13:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xILmyTV90bSh; Fri,  4 Dec 2026 13:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5200E402BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389448;
	b=RbL8vtrMWJ1C5fTBqXnwn5NN8ASADcxQ8OhFTd2HoWZyJEISGnuHw9SDG4hb5gsJhei4
	 VRt0O4FW98HqA/cglo0+qA1+1jWLMtcGQOxUw7hvKX5f50p/76jYTJ5lQeX8diCJhMvI4
	 PImK9j4W9hGtsFjb8Ae75dXSuFGzm+zX3j8k69Iq50k0jY8okn0ULUEdMNN1cHx0DXxfV
	 z/KpiFS3LWWzWbhU8WiH5i5GczUZj6lFX0gz8YQVasKJoaK8lWmtr+hnsdV/g807YTrNH
	 wi925LL1TEDIlplHBYIp76z7WYhDNoQNtwCH/VZNqCd+oZ+Fv8MhsBR5bispZJtTjLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HJU/dCnfoMW5bUAraHP/0RvWExUfGIpmgpaqPfYUomM=;
	b=HEEfa1xzcUKNsmGn11kbvlyVcQf5ewRXqxJIvBgp+DwyF9pMikKCcX7G2qUyHVesynYO
	 OU0/oWI+lnI2AMQKvQDblpMbDjwtEXAATWKQ6fiUG3PlMxHU+PFxuiaJ2DFSHZYgMIl5v
	 NaCHWmnkB4M0FomXGpBqVdjpZc4qutx5ivFBY7+V9atxNxTjE6A4+ufEJcPjGR7fXaaCQ
	 3bef2AWMSqkD4rowbQqC0jjBRTlMTsbHLadDgT61jMrUBQSXEp7a3XWHYsZhMyISDwmCl
	 muRfuMkbXcfSY8rthIdfqItQFrbrMZVL4k+SOZg6ECXKvER6KQrKbhLYcXpfVVoEYRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389448;
	bh=HJU/dCnfoMW5bUAraHP/0RvWExUfGIpmgpaqPfYUomM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VuTLjz0UNv5clW9qrZyaFIwVIwTVZ/aFPqaP+d437HHtscSZ/MB4zMezZdCKl/h03
	 n6/9iiahs5Yw0cq3T0VQ5xAQkCtqP4PHGnTMyKx9OVSz+cl6G+F7Gcvyqi/6IszdNg
	 ee34nhWv3yOSJ5cNWMLxMsZiRaOyUfaadIGyKT2qSeDEjNaZJvG0DEJPeWfTbmLSdf
	 HBt8ZXeW/7RQA6han2lmeZKShYOY+HRv/x86iNLXkfHgBRYIGZJdOHIIOLrOut5jLd
	 J3WlloTznkslVAqKRn5bmq8XybGfObvQpAog6vTeWm/lacNldA38DJjcYCw2oMD0Da
	 hZvNhD7odWnvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5200E402BB;
	Fri,  4 Dec 2026 13:04:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 797A6E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B6C961CD1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2FbUF6jBe9k9 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9219961CEF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9219961CEF
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:59 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so8679585e9.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389438; x=1796994238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jaPaq+aASXBQ92IZSNReLwrzgFbJa9dZlj9A9sswx9c=;
 b=ToH8ax9TZyW5soaiOCLbpPRnYIUQKCrAZUOlj3aFJJ8DHs9tPdOmzYz7E2DYjCNIaE
 mRqkK4kpgD33eB2aOqrRLKjISesmf9Kk4xaVLtOCjw738mhMbSy3V4YXHSXfXDAPc5R2
 ZQRyLKj+NRW9fzJO/R5RxKoZ6ZEc5zi+nbjMqaBhzwIIBECz1fgjzuvgh1a88AciIcMj
 0438BCaeJJ6FpihzXEbaoqYZCOOE/LnQGlpO1iLaGRfWLOWiZcT+MvltOFMnU+fCxAfI
 386e3VFhI6keRtHgRe8D57PBmQgMwip30XJVEBDpNNDnW7UkCi1XEffG1j1u7iJRUZ20
 6yGg==
X-Gm-Message-State: APuU4Z+gpF0itpj+R2AMSd98m6FgLIDpxbblTsPTe4fPeFHZ5HlyF+Ad
 9KbL+1jQ9Elxpyxesn9CEWTpGy2uOhHX1rJGn64i5T5h0eCLsOkNVB7jVMvQhqDBoMv3GFH5l5a
 EvOZ4xdI=
X-Gm-Gg: AZFdTZfIPe/9l3IQCDe8UbnvW+FXvqNXLWnmfa0v14ektIBJ5uZ1fMovBdtyfqS9t+p
 ptHl097WiDWbK0bOivGOf+7L3NatMJUpTxg62iNPneRITK+ikavdsM7TaNebOc8oR/xc1Dv/DoJ
 VH4oWRf6JVaoobGcgwQKJv8RmaO1GZcCGydF94PeKVQKxEgcXvUfBgyrJ19vWYbwn/hUPpJReSb
 uRaJz219lqkTERoKJe1lOZZs7gEQZQ2MbiUC99fyFQVNb5wpEB4rl6ckIVKTkQIFQbGsYTgjSob
 Obhhds/pO0+7xwMUxfgAchcjqEtkG9stJwc7yd+rjqFokxKUdcLVG+HK9iqoIO1EpNVJbVXpcSg
 BU3++LrZuQ/FlpgF/jCbVZqEhuylRFE7mm4EEmaADX5LCBe+WW8C2JJn98HPA866HCkvL2KSWEB
 1af7+p+ZPmh4QvKuPXsgxaq9qnNo5lxNIzKfmGPDAG/mKr0hO3LVrbdy2aztXcDDyYpWxuPjnGZ
 DGFgfZVgElYbJHT9bcp/FHdnusCkIjtxymmJB9NBejDglq0J3ufN3Zd7ayXc7+iKJykDumsxZYf
 jmr7EMUnluUS/v2OyFmbN04/viq1XxA=
X-Received: by 2002:a05:600c:a48:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bbeb8ef5ebmr40640305e9.31.1796389437840; 
 Fri, 04 Dec 2026 05:03:57 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm161507495e9.3.2026.12.04.05.03.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:57 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:54 +0100
Message-ID: <20261204130356.1526771-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129151325.480893-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/screen: security bump to version
 5.0.3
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
> From the release notes:
> 
> 5.0.3 is a security fix release. It includes only a few code fixes,
> types and security issues. It doesn't include any new features.
> 
> List of fixes:
> * Fix use-after-free in FreeWindow() when a window has several
> * Fix uninitialized buffer with padding escapes
> * Restore rendition attribute modifiers (bug #67154)
> * Fix off-by-one in resize CheckMaxSize guard
> * Encoding fixes
> * Manpage: correct rendition syntax and examples
> * Security: add SocketPath size check
> 
> https://lists.gnu.org/archive/html/info-gnu/2026-11/msg00007.html
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/screen/screen.hash | 4 ++--
>  package/screen/screen.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/screen/screen.hash b/package/screen/screen.hash
> index f030e45490..6d38799762 100644
> --- a/package/screen/screen.hash
> +++ b/package/screen/screen.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated after checking pgp signature
> -# https://ftp.gnu.org/gnu/screen/screen-5.0.2.tar.gz.sig
> -sha256  ca9a2c7e240919bc7ac12124593ae4529bb4eb5f7349d8857829b7e3f0b3b332  screen-5.0.2.tar.gz
> +# https://ftp.gnu.org/gnu/screen/screen-5.0.3.tar.gz.sig
> +sha256  941c98ffecdca4bff4bbd1cd6f08fbd18967353affc46521040a999dafbd39a2  screen-5.0.3.tar.gz
>  # Locally calculated
>  sha256  e79e9c8a0c85d735ff98185918ec94ed7d175efc377012787aebcf3b80f0d90b  COPYING
> diff --git a/package/screen/screen.mk b/package/screen/screen.mk
> index ed225d1983..c89d8b0a99 100644
> --- a/package/screen/screen.mk
> +++ b/package/screen/screen.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -SCREEN_VERSION = 5.0.2
> +SCREEN_VERSION = 5.0.3
>  SCREEN_SITE = $(BR2_GNU_MIRROR)/screen
>  SCREEN_LICENSE = GPL-3.0+
>  SCREEN_LICENSE_FILES = COPYING
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
