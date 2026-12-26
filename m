Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAFB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 02:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AaWZgeg/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKtmxiJY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9504360615;
	Sat, 26 Dec 2026 02:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DDTsWuuqVdCl; Sat, 26 Dec 2026 02:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BFC1F6062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798251850;
	b=scorFVpsddUfnSZRJnkr1/igKgqLTlJo4wSzhLb1R7Cm5jeN0NHH8bov65/L59Ct4kS/
	 ayBC5/0JaFGGdfLXJ7LWbGDTQ3bMV0js2xhuC16IBdb2OmW2dHIZeDvemVVlROQJdSBAS
	 /Y/fb4lzgf0kx6sUOEZlbiK8xhCxnrL8eIK2PRoY++qICyB3GPFWYUmEZxnEoqH/6Q1ln
	 IeOB1U5DsiO0CpniWs+bvWP+LB/n/s2G9ajNlJH2ogwQCW1pNevcqwkVr4TvxkhGEVjxz
	 RFbrksIPZIRUPExdZGyCjGU//G01ueidozK+2iRAQM+4Y/zJ6DDYKv2QgXQctDEYZXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798251850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8vDOZgy0JLGV9UBpo93sCbdk03ya8rlV55YCHA6F1Ws=;
	b=QSdzO7usW3bhI1jZwz/LZp1XjNZluCPxU+Ha+3lkYJ3drHZIO0Zy6CDPgFCoC6gfRrmR
	 Mf9l5cjSIYvwSXmoqm6qZnW84hUjg8Ji1UafiqUJU6OEJwTCc8qYADOew+4Y3JUUfbPVX
	 CPe71cEKZtDDcI0m9A705HlmgrrfIDQfo5nEqKRH4yFALoB31GxHOZxcPL61XhcsMS3MD
	 AV5TX3xsGiVtEKvJtqzc0x3+zkxAzSxp1vgxYc+uk/ojXRQSmhsdV155J/4Lrc6Hb6nkF
	 6l6EOXOfTbBfwW2+ZTWrYdhrcQeCo/y2ujzbXYxDaDFSMRoZQm2wGuhQY7N4r0s26iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798251850;
	bh=8vDOZgy0JLGV9UBpo93sCbdk03ya8rlV55YCHA6F1Ws=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AaWZgeg/+WuHzIAli8rFYCdmz/NZaXBvRkeUFB4HchfXZl/natnenmy06hSsyg/34
	 ya6qudc9G6ImV+/aaY6GeFr7h2Xoq5WctjnqxWhxEM6yyiWsDixjSCf9aoSXtRMiZ4
	 2a8mCDKjVpiCJy6CKVMTc7h/Wx2FybrOQ95XTtObpi256aWizGIziDLfj+l06olFrq
	 vFnV8hZeeAmHUTLiLcWqfQMRXT0Ofy9Mit4vmZ0PEI6fqy/ty80K/grYE0OT+/6sBa
	 UuDrVBC7mnSjZzDSP0mbRYYLnJG08kds5N/SuUi9ADd7X4Jt8IpjJdjrQ+LjD97bbX
	 rWtjAP5Uk/tlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFC1F6062C;
	Sat, 26 Dec 2026 02:24:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 322DA266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:24:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 238B0405E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OiCrgrQZAmJY for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 02:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 763E840543
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XKtmxiJY
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 763E840543
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:24:08 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f7656669f6so22022205ad.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798251847; x=1798856647; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=weBkSZkY2bimUeFcddFMU8S687gq8f7itIxZL8kqn60=;
 b=XKtmxiJYk/QySfZeimn7kPm+gvA6iPFdYTjLm/UtsBo7W1RMDGiPoG6pOBSBJYEBDF
 3EN2hC+hi68gZu9iFFykgKccrv7tU5+zeTZsL6loBHmL8DrJR8aUjGSHZNHEH4ds4Xsh
 jlyR01lzHcYMeQZyo0gQH1/g8G8/VCJaxks7VXn6GhXKvuefFPJMWJrXXFYTTGusvOda
 Y4rI3E8cixZLdwfa4eQM07X7zMtJfLvbAUkXIRTnIcGs4dD5ZuYNwUq4TJpUX4I1066d
 c2KP07zIiz3M7xZFacQRfd8vjfKOuvNes/upY1cP1FslD1tjQKb+LmIsQDjnoxxKSEGk
 LZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798251847; x=1798856647;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=weBkSZkY2bimUeFcddFMU8S687gq8f7itIxZL8kqn60=;
 b=kZ30vNhjsUq6m5KY9n6C3k3qib/v0TdR4crPjfiUNwJR6UmXYdS/jvtQVbwTwTJXPH
 8nnWVvwwSRoLGqqxEiZXbg1bMdA8qsObhb1ZoR8M9SKYL0xncqRAJrNypD770u8NIftg
 wyQxx85jClbfQggWz/YqjrZue0RiuGvfpSYbLrWtzt+LDeIzySvrT9YpLRw/WhFLzmbB
 VLaCkt/chsGPL0jU0SvHmjm/tQERd1UAeGdfoxsTof3axOXueykC4SQZItf9oVppPaRV
 7CPtqZ9keBpbH7jbEfgH3BPUoIKQLjSBXgargZXvKF9cY9LpbWH/NgWCYEJxk+E/D69p
 CPpA==
X-Gm-Message-State: AB4q+uHxI2kxfTJjZTnvr05dRZfORPx935gyKEroFVc+tP8HgSiIOpFl
 6JPVifppw9/IokT/evJhhFWEJO4sBRhYHQ/MM38XGGz0gG1VaQfMHIjdwBFTxg==
X-Gm-Gg: AZFdTZd6Najrio9Ct558LGtxw6iCmxBEurLZF9hO2tW9S7Y5zNWMFcKJ2K9+/DakWVJ
 B7LHWb6NjXyqWCmbb9NAj2YZ/E05pEpe8d5nwB9VTh9KskJUzg74xSsNFQa15w8XqrV4PnJnnWr
 9ZEuGGHrmpJyXMJ76qf1Ps96GYc7662xzozTYBLraCPsHZl+d91Z64/zuuhq8FiU/BKuQhBtHn3
 X3+9QYYNyQWecU5zKbWFrt4HWQlPmyQ/u9FZFdHRUq0mn9O48s4YoPA6ua8pS+CzAfZonO8CRiG
 ihbjxZS8iq+SFdnXk5NhLW9iajvLzVzYo/bzvkZ+qwU3Zd+ot+AEbw4oEIoYccVnbMMbAtM6caH
 vU6ZpAvpL/c4x6XE+QpE0hVhjKhl3LzO+oSZ8C/3jbCRul18pz6DIT7XXILI9NYPzy1QP2tv96G
 CMLLCZ7OzU6F5Z86PowRc9fUDLApFhJK2QBS/+41wOwdxUSZKTAnbiKvzOev2VjJvYG5xPwb4Re
 gggpJUKGKBt7qmokVFvjhuzYTuXbxZYKrwWKLcvi3wMAADrSIXDSDSV9SqOu8Iv9ZLd324UAPA4
 Awn7jbcpsY4y3J/MUP/GpUT0TBPgEO5xSjTwWvSEk9jkb+/yX0M=
X-Received: by 2002:a17:902:d54a:b0:2f7:5ca1:d78d with SMTP id
 d9443c01a7336-2f7723dc446mr110788775ad.64.1798251847482; 
 Fri, 25 Dec 2026 18:24:07 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7cd43009bsm21579345ad.9.2026.12.25.18.24.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 18:24:07 -0800 (PST)
Date: Sat, 26 Dec 2026 10:24:03 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Message-ID: <ay8lQ6FhUTWMEHzU@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay6Vh9yQKknkOvwv@windsurf>
References: <ay6Vh9yQKknkOvwv@windsurf>
Subject: Re: [Buildroot] [PATCH] toolchain/toolchain-wrapper: strip host
 paths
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Fri, 25 Dec 2026 17:13:22 +0100, Thomas Petazzoni wrote:
> I'm not sure to understand what you mean by "keeping $(BASE_DIR) out
> of TARGET_CFLAGS", could you clarify?

If we put -fmacro-prefix-map in TARGET_CFLAGS, packages copying CFLAGS
into .pc or *-config files leak $(BASE_DIR) anyway. Plus we want to
skip gfortran/gdc, so the wrapper is the only sane place to put it.

> Why don't we use the same in both reproducible and non-reproducible
> cases? I'm sure there's a reason, but perhaps we should document it in
> the .mk file as it's not obvious (to me at least).

-ffile-prefix-map remaps DWARF too. Reproducible builds need that, but
normal builds want real paths for GDB, so we only use
-fmacro-prefix-map there. GCC < 8 lacks it, so I left that alone.

Good point, I'll add a comment in toolchain-wrapper.mk in v2.

Thanks,
Jeffy
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
