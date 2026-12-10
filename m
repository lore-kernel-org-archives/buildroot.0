Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C421606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CLYN9fAb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52FBF40C08;
	Thu, 10 Dec 2026 10:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EOdBJdYQ8Oeg; Thu, 10 Dec 2026 10:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7068D40C00
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899600;
	b=CpZit7BQJBVxU5mO8N0eTag7/ihduVLh7D9iUArB8ynlsB35pkqcUWMl3FoGHsDI1g63
	 89swqc5MsVEjiVdEmvKX8oxWJkurqqls6rFpmwBTB8FlhVPYlBrN6CIns6fHoOGq7v1nz
	 WbJJwHQmqvBwr3XAr+1ffjrAuAIM0A8zXFIBOOHlQhZOgQHyXO4/M7++ebu7Ib1kAOBRP
	 AJUizhl0fM0cXJWn62Q8PBa0qaabbDmPnL8qOQD1dNFfwyvo/PNRM87osptkpw8c73rtS
	 vWbQeg7nNBO/FU/OBTvnOs3bJrOLRofRugh9LEdCVQVNsIsuGKy1iFOlZaODsqYH8Dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=fLkFuArugSPC6bVCIuuvsrqNHa2FGajMr1YSOv2Aa2E=;
	b=hvf7FxEmsU2ANpRynbTTIO8xXy7FUmB2HCGZKOUUGNsKo8/qKLWjA1g/RWiv+9+/R2Jw
	 3JRoQN2kdHWZzfbvYbqezBIW364PNZckWFVTYFJtZ3xM3hvvd4klZmNVTioP+GRKMNGVw
	 8CgIHqNSGOrRQj8SYbASV5NUDI16AwvLnlgkojya85g1wYQzr4jPWnoKfm3iFf3Gz2LhJ
	 ZBvBqaQHaSgGdsTc3t/JZHhq+KraUzyyKimo9k5KhwJoH9x+CfLb0QPpzBTG+l9NO2Z4U
	 DPBZvJq4Y9v7DCDElcoC5PMg2ftM6Ob1KF/5zu8StGCgTKs2qLR6Gvu053/1poyB9Hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796899600;
	bh=fLkFuArugSPC6bVCIuuvsrqNHa2FGajMr1YSOv2Aa2E=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=CLYN9fAbVl2CmwooF/cybm68hLKheBus8vs9QxiMacKvvFh/nr1LE2jo8NoQovPv0
	 xcQBe7fK4uj/mc7E13c7A9k2KBYrTgXaSSoo9LKup4Q1NAPdl2RTd7Cyov3aGz4Knb
	 5BNCD/O9nuZdnMsbJbMO2LlF/VzSsFPqD8wV1xrW5Fd34YviCbmJf9MedSeRoPJwMK
	 N48wud1xhDyeomvIAAwTeEFrXIXBcFE+x2QF7SnEapUeNkqDzBbR3cCKuYArkNgpUs
	 +mhzaUJQu2os2OQEpLiT5JNo61OW38umrhBh9E8T2qsWJPM30jCjA/uuXgf+X/N8P5
	 zFk8TmIZ3WP/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7068D40C00;
	Thu, 10 Dec 2026 10:46:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DBE3847A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:46:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D5DD86085E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:46:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OgCklO1-sVcW for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:46:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 951176080F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 951176080F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:46:36 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 7D2C42C801F3;
 Thu, 10 Dec 2026 11:46:34 +0100 (CET)
Message-ID: <11c6db96-8fdf-451d-9a6c-74db925913a7@bubu1.eu>
Date: Thu, 10 Dec 2026 11:46:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261209215719.3969540-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261209215719.3969540-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/apache: security bump version
 to 2.4.72
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 22:57, Bernd Kuhls wrote:
> https://archive.apache.org/dist/httpd/CHANGES_2.4.72
> https://lists.apache.org/thread.html/lybrz9hzyz79gbdmoy91dzlb050c2lv5
> 
> Apache HTTP Server 2.4.72 fixes the following 14 security issues. Users
> are recommended to upgrade to version 2.4.72, which fixes these issues.
> 
> Summary (1 critical, 4 important, 4 moderate, 5 low):
> 
> CVE-2026-137827  critical   mod_http2 RCE via host name lookups
> CVE-2026-121991  important  mod_ssl: use after free affecting
>   ssl_callback_SSLVerify with per-directory SSLVerifyClient
> CVE-2026-130807  important  mod_ssl UAF in connection shutdown with
>   HTTP/2
> CVE-2026-138782  important  mod_http2 method pseudo-header NULL pointer
>   dereference
> CVE-2026-141404  important  mod_http2 assertion in stream setup
> CVE-2026-106165  moderate   mod_ssl HTTP/2 per-location authentication
>   bypass
> CVE-2026-128881  moderate   mod_authn_socache race conditions
> CVE-2026-136280  moderate   event MPM defer_linger_chain UAF
> CVE-2026-137884  moderate   mod_http2 mmap() use-after-free
> CVE-2026-58577   low        mod_http2 Use-After-Free in nghttp2 user_data
> CVE-2026-130902  low        htcacheclean escalation of privileges
> CVE-2026-135118  low        mod_authnz_ldap incorrect authorization with
>   "AuthLDAPCompareDNOnServer ON" and "Require ldap-dn"
> CVE-2026-138785  low        mod_http2 race condition in allocator
> CVE-2026-140065  low        mod_ssl per-directory SSLVerifyDepth bypass
> 
> Signed-off-by: Bernd Kuhls<bernd@kuhls.net>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
