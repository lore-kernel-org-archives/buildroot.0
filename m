Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D79606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 01:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ohaiqXQ0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30A4B607F5;
	Tue,  1 Dec 2026 01:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDIvi2hTiLGy; Tue,  1 Dec 2026 01:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 495B86077B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796089292;
	b=XZ0HwSCNhBJwRht4ZKMY6VL42crqCH3EIu0jzn8++E2d9T4hjr6hqjaOAIuRwRJ2JFrz
	 M5AbSpeWcAnrBdgeYDFoqyTOOUI5e3JPbss6+eQVtQb7aRVbHIYoDOZ+/xo6n5SLtD/+8
	 1QnFqifMpdf+EjkbqkzrJzwjuVvA/A+7rT7epVTbBBORphrhrlLRasyzpABinoZiIItFT
	 vGLOYXhLxwWmcLQzLLdQz/QRWSsaVv4Iy/rkRknRzZBMjTOldEQXH3FMNGb3bbM80y8cc
	 GZfzxYcEa6V1PfCsFQiZRYq3qTyoDzRVUnkyX28Ih91UPRia83FmHWM3z1mfov6JX+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796089292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=OnJec4Reik4yLaIfrNjvXS/w1wfnaMj3oyZ57dlsSCE=;
	b=iT08kZKkUK97CwADkq4aTUwt4c++jL6DFOBrHetUVbpPGvh1yYTiq2z9OhqrEdHvdXzM
	 6KSMCI64cpvTqEPS56FSMJRiQWkdQYf0LShyQPwsuHkK+5yBwPqlKdCG6x1eNTPVT0Hs1
	 xBimc5aWFlGVRYbVCxf9qoyfweG9WTbEBMDJ0dIdoZJNep5TzeywKq8yEDeO+T+kB1XBq
	 EYZ5fi/3DBVlksYxEwXO72pjZVXrTy9BO9AWdiUpPswdLxK+aA0bVPrun41SexHZ/JfMI
	 dE4sx6zJM/4doX0UDLTXolEaOGnYmID0A4BYkMLa4fzYSMWv9rZIRWngfKJ/21PId2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796089292;
	bh=OnJec4Reik4yLaIfrNjvXS/w1wfnaMj3oyZ57dlsSCE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ohaiqXQ0PDMTQmKtRasmKdeYDyo1WZ/eg2OdsBcr8Iu5NAlW6ARNCpDbqj4NvoAEp
	 B/O67yGIqddfQdS4QxKg3+7MUJkkTQrK9ldqgyR53li0g+XwFRTxqvBegqXgB31L2f
	 qPjmdAeaBUjenZxtsgYz72oxNI9xRhdZ/y6wWkB+nCEz5Y3IQGEm8OzStHOrf0G+Cz
	 34CUHoXqEqQ5u0FTE2CvOBORsEVMEoHC+h5f+p5k3KESVVXkVX896dBhgchTD6i/0M
	 0sQ4kFc8kkSsk7uXKFpWu5zRLOoU7uvesGw0/w8OCq8Vhu+Vma833MhByXp3BTGZ6T
	 hCVu9l6XaB+Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 495B86077B;
	Tue,  1 Dec 2026 01:41:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 699ED325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:41:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 526C96077B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:41:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8T8KmeuTnEZA for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 01:41:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 346A460778
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 346A460778
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:41:27 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8190F2C8564A;
 Tue, 01 Dec 2026 02:41:25 +0100 (CET)
Message-ID: <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
Date: Tue, 1 Dec 2026 02:41:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261130171408.3637890-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH v2 1/3] package/dracut: security bump to
 version 113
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fiona,

On 11/30/26 18:14, Fiona Klute via buildroot wrote:
> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
> 
> This release contains security fixes (mostly sanitizing, safely
> loading, or otherwise validating various values), as well as fixes for
> cross-building an initrd. Most helper tools are now installed to
> bindir (for Buildroot: $(HOST_DIR)/bin), so host tools can be used
> automatically. Busybox is now supported as an alternative to coreutils
> and bash. Please see the upstream release notes for all changes [1].
> 
> Remove the merged-usr workaround, fixed upstream [2].
> 
> The dracutbasedir variable is automatically derived from the install
> location now [3], and dracut-install is searched in PATH [4]. With
> that overriding dracutbasedir and DRACUT_INSTALL is no longer
> necessary.
> 
> Add patches to fix use of DRACUT_INSTALL_PATH [5], so the target PATH
> is correctly used to find executables to install.

 From what I understand these don't fix problems introduced by the 112 
-> 113 branch, so they shouldn't be part of the version bump.

> 
> [1] https://github.com/dracut-ng/dracut/releases/tag/113
> [2] https://github.com/dracut-ng/dracut/pull/2619
> [3] https://github.com/dracut-ng/dracut/commit/d076dfc495ef872e3fab866e82c80ee5eb1864ea
> [4] https://github.com/dracut-ng/dracut/commit/922657c583f7909f1223cf69024d4c75cbd98946
> [5] https://github.com/dracut-ng/dracut/pull/2745
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
> ---
> While the release contains security fixes, it's questionable if the
> relevant code could be reached with the existing cross-sysroot issues.
> 
> Changes v1 -> v2:
> * remove cross-sysroot patches, left unfixed for now as discussed in
>    review
> * drop later Buildroot patches that required cross-sysroot to be fixed
> * replace DRACUT_INSTALL_PATH patch with current PR state (two small
>    patches)
> 
> v1: https://patchwork.buildroot.org/project/buildroot/patch/20261126192435.1826415-5-fiona.klute@gmx.de/
> 
Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
