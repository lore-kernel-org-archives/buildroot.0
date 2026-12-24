Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0430606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n/tdiuVw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80352811A4;
	Thu, 24 Dec 2026 10:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Q8dguwuNBCp; Thu, 24 Dec 2026 10:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33FC08120E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109952;
	b=IBGcezCH6MkIIwJJTgTwJsPijegVIvvtc8GHfSgjx0N4L+oV0orPSYRg3E/3MoFDDpE7
	 DtGyYZDgSlpo7BlXN3M0GPjWjN4a+tmwgL6b3/GWXG/2iLC2skjy8u7UDQk84D7u2sqdP
	 WR0FqKfaH7c4aAwFiZxXlH05Cylw1SwNzDKogVmOKH2woecCjRqLPlYQEHIlu+H9iG+Ct
	 0duHhtpKLdnsVqkAC5liG+nb+aGDPIVxIa8dd1CMlFUsIv/SM7TIc8sBJk4urQPlZCXOb
	 1m/vnnVBYO/8sFohRgRQzv3cbQhK1WcpjXdFrDDQzfDUv4O7hTlZ7qqGTXj3f9BO5Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uWW8V4Gw4+SOpavbHijFK2Hz1Rchw34XEjVCaZ6oZfU=;
	b=RHEyDlsEGtY0Xowzu8SoFzzmP2M2pM9b3myxbnT1eTRxYbLfsBM+J5qJnlfHHqpCyKgT
	 Eeg4kl40cJiCmuQBNJuvwziOj/GzLihmVEzA1Nvh0iatSIf1bmp3Kax202LyNDGJ89f7B
	 ksEwp6ewjLbM0NaAYipVJEA5HBJ4SRDJFIzg2U89O6mtQlqyFHkNrUn7MYP15O0CsZmby
	 uSe4pQngPq4p1/ZtyooZvmVHmyT8+vNwVZeeMOZ7dn4vyDD31XMJXyabSyE2KLDoix4/1
	 D+sk3Ejl39I4YvWBCVD0dplhEQiq85djkKI8L6RBK8EybE8q0xaifv1H94P6mq9xezg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109952;
	bh=uWW8V4Gw4+SOpavbHijFK2Hz1Rchw34XEjVCaZ6oZfU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n/tdiuVwlzqhSIg2KzrCQ+tiCSCpjLDINFhaYKIL6qQdmRIE9NCKMxCGud3G/TROO
	 yt+ZatuO3MUgZwe6GUEmEJ2gfGCZbp12saHaB4b6ziw67QCq90+ReY1gxBCbO8gFva
	 bzXh8vTd3UmHvec8O39HUiCtrRUPToKSjOuYun9wbd5B+nPbInBlrJCol95DLsTMSX
	 6jsPSw4cglX67lHlxCiouqknsPyBmjpw+9hZ7WRa99qfB4fcY5+L7mwrokbpCR/dNr
	 aEpa6ZTum50tNBZPHVt6si5AVZgmo2TNa07Kray2wFOSSviN09Db15ZHe17EYjOzDe
	 LFBaB+rPOXs2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33FC08120E;
	Thu, 24 Dec 2026 10:59:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A56C3D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 96445405B8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gum5VBDsnOih for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6A1004008B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6A1004008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:08 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ee39ea767aso2218915f8f.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109947; x=1798714747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OaTeTok+8eDi4/NREOcSPvQGvZ8hjYtas5dxpfWTekE=;
 b=CSUR4WD93JaiafFSNXcd0ieggrQUiqHLw1xzBCpg5NZY3YRALPxwwiPcDlx7IPIGYl
 5aYUbqLMc8wnZQU7qo6JWvLSEWirOj+KAgR4zPwlODkvLGDMaRIedEn87WEpqcRPXhYq
 a8DoHEASvvtBm3JKbQAjO7vRlyibWwCMcyRH3lNRIiR2hXGmcGFimpZs839s+4Mbyb45
 5trjfBZdbypiAxvtemLi4ewqrd6jrnqG+pAbpvI5SyDtKRwTf7bMOLucEWDmWXu0rGX3
 TBiLM2xaXT8GhjAV+uMv8fIpJuM+Ro+FozZ9IXryKL/z69VCH1w7R9g/odTTgverpmnO
 WdJg==
X-Gm-Message-State: AB4q+uHmVFHKTkQy3IVeERXTpTq8Kp73GaiZwJZSfmWGcxkiPUsgrRXQ
 UlYoHuczg7VRNUfAUr4H495tNkBnz4+yD0AU4DuN6Re3F25VsDU+OQF/+sgCxdwiT7kN8zFdK/S
 YAfp4k50=
X-Gm-Gg: AZFdTZeltY++jPMHLHcu58LkDXmUkHB69CQxtx/RMHh8vWxYOJ/fWOxwh2aJkDhWSpb
 3Ya6WvBNQxN3KkIjpiAE0tnkjtYe89CMi56o7W2HsV53XBAPSNuaDsidqUseYtFVvLdNTgVn7p5
 fgxt2r7zBbIuuQ5xCad27Kxu3Ycb3uQk62lClT7rTUYQ5ugX1F22MAhELLUDSTvtTYYnHG3FpSi
 aQafH467U8ROjxEnuvpBpKUng7CAl5DKheXSrbb1hNaeB05HajkF8RgGqmZF04Qs3NkfujFs7Wa
 d42a/7oadDgocCGYG1C5F1hVSSWbaHn913OEBQv1qWicPvO9q9R6JMuNHnBGVaFmufk1GCkIkK4
 4ws8I8pDq0folNC5oEs/QO5J/HVWeHWlu4+DRZGcrQcWVmb4IXDOcMEACxgZmg+RFhmpnAYguBZ
 dBmKlQKYg3ppaqycj1pLh3CXy3a9eFamkplG4H7yM1iUyjst9wU4hc7pwOUVSdKKA2uEMNdycLv
 KaEjWU2am+X7Lw6Vl7rbIC/5fUspehnQRmcHJoPlWfhCcrUg5ZW8GmIQB3DQwnjEtWwrvkKBSNw
 B8aIj/p4GLLlyEaESxah25SVBEPTxQ7TmaZcDz7hbEXqBhTOaLGo
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id
 5b1f17b1804b1-4bdcf80cfe1mr153340485e9.0.1798109946768; 
 Thu, 24 Dec 2026 02:59:06 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm310306245e9.4.2026.12.24.02.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:06 -0800 (PST)
To: buildroot@buildroot.org,
	Bernd Kuhls <bernd@kuhls.net>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:03 +0100
Message-ID: <20261224105905.689802-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218205005.1264098-1-bernd@kuhls.net>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/samba4: security bump version
 to 4.25.4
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
> https://www.samba.org/samba/history/samba-4.25.4.html
> 
> This is a security release in order to address the following defects:
> 
> CVE-2026-151236:
> talloc array functions truncate large element counts to 32 bits
> 
> CVE-2026-135115:
> Local privilege escalation via ncalrpc_as_system
> 
> CVE-2026-125632:
> Unauthenticated heap disclosure in the svcctl RPC service
> 
> CVE-2026-125636:
> Samba AD DC checks userAccountControl as a decimal value but stores it
> as octal or hexadecimal, allowing a domain takeover
> 
> CVE-2026-135112:
> Samba AD DC checks only the first of several primaryGroupID values in a
> modify request, allowing a domain takeover
> 
> CVE-2026-142144:
> Samba AD DC numeric attribute OIDs allow duplicate objectClass elements
> in an LDAP add request, allowing a domain takeover
> 
> CVE-2026-142146:
> Samba AD DC paged LDAP searches with numeric attribute OIDs use freed
> memory
> 
> CVE-2026-142145:
> Samba AD DC frees a running search while it replaces extended DNs in a
> modify request
> 
> CVE-2026-142149:
> Anonymous LDAP search request causes a double free in the AD DC LDAP
> server
> 
> CVE-2026-120375:
> Unauthenticated clients can make AD DC services allocate up to 256 MB
> per connection
> 
> CVE-2026-135113:
> Pre-authentication heap overflow in the AD DC LDAP server
> 
> CVE-2026-142147:
> Heap overflow in the Heimdal KDC while decoding the transited field of a
> ticket
> 
> CVE-2026-154253:
> Heap overflow in the Heimdal Unicode string preparation, reachable
> through PKINIT
> 
> CVE-2026-154254:
> Heimdal interprets Kerberos addresses from the network as internal
> structures with pointers
> 
> CVE-2026-154252:
> Legacy PKINIT requests of the Heimdal KDC can be redirected to another
> service
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to 2026.11.x. Thanks

> ---
> Gitlab pipelines passed:
> https://gitlab.com/bkuhls/buildroot/-/commits/89f5a3a33e2e17ec434808313f87f95fae341cba
> 
> with the same exceptions as seen with the bump to 4.24.7:
> https://patchwork.buildroot.org/project/buildroot/patch/20260910203818.2550925-1-bernd@kuhls.net/
> 
>  package/samba4/samba4.hash | 4 ++--
>  package/samba4/samba4.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
> index 5b75a89a16..69e1ac1c54 100644
> --- a/package/samba4/samba4.hash
> +++ b/package/samba4/samba4.hash
> @@ -1,4 +1,4 @@
>  # Locally calculated after checking pgp signature
> -# https://download.samba.org/pub/samba/stable/samba-4.25.3.tar.asc
> -sha256  c16093f019b82c36b18e261d7719e6ccb3a9cbe4c86da3c94f2474f7629f0f34  samba-4.25.3.tar.gz
> +# https://download.samba.org/pub/samba/stable/samba-4.25.4.tar.asc
> +sha256  1a9e4545100e412e5404879689e07be8d9ded2b9675745984dbe115ec3e61355  samba-4.25.4.tar.gz
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
> diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
> index 16fb477766..88f7bdd56c 100644
> --- a/package/samba4/samba4.mk
> +++ b/package/samba4/samba4.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -SAMBA4_VERSION = 4.25.3
> +SAMBA4_VERSION = 4.25.4
>  SAMBA4_SITE = https://download.samba.org/pub/samba/stable
>  SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
>  SAMBA4_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
