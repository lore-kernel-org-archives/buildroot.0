Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F452606A334
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mfzAMf7H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0EA2585ED0;
	Fri,  4 Dec 2026 13:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YAnQ7DLdusSX; Fri,  4 Dec 2026 13:02:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1CBEC85F1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389370;
	b=O8AKs3QnTVLnc9lddt2T7ZoBODKgOhqRW0reOzJZMcLcus6hEJ90E4RvdahA8Z2N3Zru
	 LnboKDe76dL7lb+2A96epMg8AZJWviN9rmUN1roRwMQcIJsNxYtAMWIbTpRhFEIkb8MPL
	 0niIrdZLv9+B28KjEZ3uq0gY/sQ7Avs+j6OeOqjzvs3a8D01tfF15xWUPd1Bwi7Ewv/YB
	 8fpjTFK5BpvlxvermFhKFOeNzJIc2GYNmx4iwy32GDwmma1KDsG7RefsRP2Ujs2JvKA9Y
	 i+gsMn/N7krdLwBcvFeryZfM8dEMeaOYG0QgsS9MBlSda8+Vtsejkip4p79xFRWbP2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389370;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dRY8FamYWIykaH7eQFnOd2XDEiuzWY6X/RWD2rXBCPI=;
	b=rOeN2YR098v6mXdqocVRm+qv8YGj9wtix6/cGFQhXfM9OCjALX9PEVkOBawr2a0wuvgZ
	 xN9QxVctggCIrlvlEmQ9effWWwbW1Pp+2bqF9LeSgYYOvj/6FWQtOf4su8WNgMEU77Far
	 Js1h9aO6WOD72G7VJdngjp1eaM8ZKHTB6Fk0iqyRYYPkz56wbay3YAdjTPhsv2L/NoObG
	 rDCnG+eg2hC/P1CA0F0x9tzoEjxme02bqRHDXfKWb4C0pje0Xblj0QrZ51/iICxjU8w6I
	 kNoT8OsV/LS9YAufDAOsqzcK1ycToZw9Fs2P47RXHnjSsEDMjzJRwmJsKsCb2dBH58A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389370;
	bh=dRY8FamYWIykaH7eQFnOd2XDEiuzWY6X/RWD2rXBCPI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mfzAMf7HqDCl2XW9YgXNm+XofCX1tO/8Qdmko2L9cVEN8Q1KicW0wlT/qQ3quTEJO
	 XThcRG6XfJQDYxvwVBKzKgxEaWLA957sFGig/nyOfMY/uWVeSeipUcSGieTKpOCscT
	 45OEkax82N3KVCGc1d0/usQYuuws/BB3yC/JqILIU0rfAWUUVmXIZrjLqgw1byxPdy
	 SWEhM+zmQu18RBEcysNRbTvtqT5GpAkwLJADt1rRHBBGXjWAf27MPzMHJ50CtTGFS9
	 PgMatLiafPeJ9kMiONx9LxMxg2Gw8E7r9dLQF0/fyA21ZYTkXaP0I3mVux3dzpzcXH
	 xBQgbglq5OOwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1CBEC85F1A;
	Fri,  4 Dec 2026 13:02:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E5749D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CA44085F73
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9T2cwJBP84zP for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AAED585F1A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AAED585F1A
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:47 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso393088f8f.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389365; x=1796994165;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Z/LGBScUX6NynHVYqPta6WA2sTiF3QgJavpigHenL4=;
 b=T7rg/xgS6lPhGsiOr/BUqMsOz7FEUz2Nc/EJGNyLCG4ehiN7szMu/SZmTcFSsiUkAD
 XQfDAjeOaXIf01vVPO4gO3kopgLokUsVIT0anhqZhjiRh82CIdHQ34e5AjZ7MUSaQVxL
 SUuVAPTdLpz1VlDnljgtxS2VmKJzJDN94erpbSipkHJBdFsj2xXtF2DmDccyOdjjc78Q
 EqJnyluGFIkeW36yG8nHqelBn/NrpRklwNS9gZKqIBjNaPS78kgnNdffSiqZT4vISb9O
 CYwFBI6T1cEBa6Po9rvpBcZVpbEZ1Wq04esZHa5EBBbkPOA+Dm3ZvPRM81q7HTEMDkYq
 kdmg==
X-Gm-Message-State: APuU4Z/h3X6d25ydsypzM6uwXShVhZ6OZ1PtPBCBDAVOAR7TXbn7JfsP
 O5Tbb5esSev7u+PktXFjJdKeRElCMaWYKdmJ3LrmH+7s94EPiFZEfqZKqiYWLVjFnCFcDE14dpB
 +mzCjSQw=
X-Gm-Gg: AZFdTZep/XpqNSY9kYjjf3I/SOvT4xt1iiM0lMLXxvj/RyHW5mIC9cnNJiJys+wTHeR
 EM07hTzjczE3Oi+BuBpo+AYPpDDcSOTUxTUU/zescY6kGiauOxe70hEVulx0lrpOiSprtXsxaKS
 4sqMMt68tyGcaAbjgBxLHhyuTSGStLBYX4/jshT9xiYVCg29PyiDEpBMcUSFcN5B39srFBW6D/T
 OcspOgJGdYNA4BREWcM1Lkbrpy2YmV50L5LbMaKp4C+gwbBeH8oWIfWx+2k5qUBteaSVlAze0BT
 FEEKGKjpoCiL5RcRqhRR6SjVdy1r4tNXtm1c66wHbh7Ns8BpjITXgNFI2Rx4CNbBDwCG+iMKzB+
 DYnCWual/73oy3XmOR8S211/2sQ9poo1N0Hip3Xt3eMBuZVU7IwKjihFY9gRLl5aMMUuIldbdkT
 NJh+QE0N8+48bPaIBLtgV2kKvSgfWwEGsTbrm4aI6vwOXARJt8YhYPoa0lVbnawzDIffZ9abuJi
 2mngTjr0hHk7PDveyM570e4xR5/kA1rps9vNA7Wnoi0lq2lLPXln0whmHesVxWQTUbQjW4S/5Qc
 ZyP1c4ZAUjCgVCPLyG93MrZTXvslViU=
X-Received: by 2002:a05:600c:3b9a:b0:4bb:f078:9a47 with SMTP id
 5b1f17b1804b1-4bbf0789a4amr1857145e9.17.1796389365437; 
 Fri, 04 Dec 2026 05:02:45 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm169668545e9.2.2026.12.04.05.02.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:45 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:42 +0100
Message-ID: <20261204130244.1525960-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124090801.316109-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/cryptsetup: bump version to 2.8.9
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> This is a stable security bug-fix release that hardens on-disk metadata
> validation (LUKS1/LUKS2, OPAL, BITLK, verity) and fixes keyring handling.
> 
> For release note, see:
> https://gitlab.com/cryptsetup/cryptsetup/-/blob/v2.8.9/docs/v2.8.9-ReleaseNotes
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/cryptsetup/cryptsetup.hash | 2 +-
>  package/cryptsetup/cryptsetup.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/cryptsetup/cryptsetup.hash b/package/cryptsetup/cryptsetup.hash
> index a0ef7aea9b..3e5e4ae572 100644
> --- a/package/cryptsetup/cryptsetup.hash
> +++ b/package/cryptsetup/cryptsetup.hash
> @@ -1,5 +1,5 @@
>  # From https://www.kernel.org/pub/linux/utils/cryptsetup/v2.8/sha256sums.asc
> -sha256  3acfa685f2dd7fcc832e0b77bc7093aa7da554a51ce8dafbb4138eaa854eee35  cryptsetup-2.8.8.tar.xz
> +sha256  8667085a4f59174928948b501b4a2a68f7f1cce1cfe46170b8f40fa6534742b3  cryptsetup-2.8.9.tar.xz
>  sha256  45670cce8b6a0ddd66c8016cd8ccef6cd71f35717cbacc7f1e895b3855207b33  COPYING
>  sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  docs/licenses/COPYING.Apache-2.0
>  sha256  28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5  docs/licenses/COPYING.CC-BY-SA-4.0
> diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
> index 643a2b3f59..11657bf557 100644
> --- a/package/cryptsetup/cryptsetup.mk
> +++ b/package/cryptsetup/cryptsetup.mk
> @@ -5,7 +5,7 @@
>  ################################################################################
>  
>  CRYPTSETUP_VERSION_MAJOR = 2.8
> -CRYPTSETUP_VERSION = $(CRYPTSETUP_VERSION_MAJOR).8
> +CRYPTSETUP_VERSION = $(CRYPTSETUP_VERSION_MAJOR).9
>  CRYPTSETUP_SOURCE = cryptsetup-$(CRYPTSETUP_VERSION).tar.xz
>  CRYPTSETUP_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/cryptsetup/v$(CRYPTSETUP_VERSION_MAJOR)
>  CRYPTSETUP_DEPENDENCIES = \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
