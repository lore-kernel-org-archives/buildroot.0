Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F404C606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fCkAw0mv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA27040656;
	Sat,  2 Jan 2027 11:37:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PcRraLYU8MF0; Sat,  2 Jan 2027 11:37:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E375A40689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798889832;
	b=MAvc0zEJOfK58fHx/8/iqrEH6h1QS+NIAtOeMReWpaoXeuSmNTrrS2Gpmi0GCeK6/was
	 egtWMUR/MGqiCw8RTisaT5AVb041FAFW5oZ7ZvrX0OaNpgZUMlP8F47WPyVe+9yaclcH0
	 b65W5whl/BRyx9mIVES9fBRL/YZK43jkm58oObEGtQVwLbyq0CDGR5qW6l5xr/Qf7tOB2
	 XXXoVJVMugHmHStq7lee6cVezWWcza5STIPju7Xmlczeq+PHKmQmmlVCXFOa33vlMo6O8
	 9HALA5jGGYNtQfFobdavdO9n00HWmk5pK4Chxe1sTICvLXmXaJeAjhV5e49ssfiX1lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=b39ZpO048zcLcWAQp/XPaZV7EfvNoRmRkNJZC4DKiuQ=;
	b=gQwYmnwqaa7/K0Y6CpZ4E+wnvXFhrDT+mxYF0vL8wC0vC0d82pP9MvKvtn9XIpxs5Mhr
	 xrYx8buuAVi4EAl0YEFacYn2K3t7XBN9IK/6DuUhThL/UaMH65I+eNfKKBJ3IyhOdYIoI
	 1lNott7cOtDdz0WwQZXDDaFeGGHri71C4/HYXI9V1AizyxeffvnO/9C779ts0mBmG8T0N
	 0rPE2Pf/1lfbvqaQeFr/oNOKOiJoEcBw0BJ+Uz8H/ZT8RigH9Rh7f4rj8J6y9XokalMS2
	 PRciXRGD0Xs1viXuH9feo5jqMNnsV9BdgQVEHj4RNe3cJzUfmjBxFjYY4vCvn22lQ+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798889832;
	bh=b39ZpO048zcLcWAQp/XPaZV7EfvNoRmRkNJZC4DKiuQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fCkAw0mv3Mi9Xtbo1lUV1VAx7y3qqJ30rSX4za2ZKD2PQ6Ck8l4H0maAEfR2yu88E
	 u5GXIB0uYDv9kylfB/l+nIxi9oIwFe/bBsGxfuXeXTpwzOp1UNyINYPYD4RBdQGXC1
	 nT40DMYzwOdFo832hIIfIJNAkUgP8CDRy+jSECa28FYrYJcs1T/0Q8U9rMvuYn65EA
	 rCsBzE78i2npIRHYArHDocCcvEKwQyq5/Jo5rJ1bwDLJjFiwrUZ5aHBQHyHm7D20DY
	 BlqK7iD5vOq1ISxhjHqscUZ/N+MgdCLwFwWyXGYS5wqtjSnaNhfwJDPxPCsYTuZiID
	 FSRJGaEWfVp9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E375A40689;
	Sat,  2 Jan 2027 11:37:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 02499960
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:37:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E7FAC80872
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:37:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GSZoVX4TvYV2 for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 11:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AB25A80870
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AB25A80870
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 11:37:08 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 790E35FFC0;
 Sat,  2 Jan 2027 12:37:02 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 02 Jan 2027 12:37:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:37:02 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Daniel Price <daniel.price@gmail.com>, Martin
 Bark <martin@barkynet.com>, Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
References: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <207aa1aaf8e31eb8b43c98e8522b23f5@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/3] package/nodejs: fix build with external
 libabseil-cpp headers
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/01/2027 16:27, Thomas Petazzoni via buildroot wrote:
> When Node.js is built with shared external libraries, configure.py adds
> their include directories to the global include_dirs list. This causes
> these directories to be searched before the bundled copies of libraries
> such as abseil-cpp.
> 
> When host-libabseil-cpp has been built before host-nodejs-src, its
> headers are installed in $(HOST_DIR)/include/absl. Since the host 
> Node.js
> configure command passes --shared-openssl-includes=$(HOST_DIR)/include,
> this directory is added before deps/v8/third_party/abseil-cpp. The
> bundled abseil-cpp sources are then compiled against the external
> headers, which provide a different API, causing failures such as:
> 
>   error: redefinition of 
> 'absl::lts_20250127::base_internal::SpinLock::SpinLock(absl::lts_20250127::base_internal::SchedulingMode)'
> 
> or mismatches in raw_hash_set and CommonFields.
> 
> Node.js bundles a copy of abseil-cpp matching upstream 20240722, which
> was compatible with the libabseil-cpp version previously packaged in
> Buildroot. Commit 267a6fe44f2dc9d1565566976d530e9d01756be1 bumped
> libabseil-cpp to 20250127.0, whose headers changed incompatibly with 
> the
> bundled V8 copy (for example, UnscaledCycleClock::Now became inline on
> aarch64), which introduced the header/source mismatch when V8's bundled
> abseil-cpp sources are compiled.
> 
> Use -idirafter instead of include_dirs for external library include 
> paths
> so that bundled headers take precedence. Keep the previous behaviour on
> Windows, where -idirafter is not supported.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/36ffda8f9f4c2fd49f566e2dc91b557ddd749985/
> Fixes: 267a6fe44f2dc9d1565566976d530e9d01756be1 
> ("package/libabseil-cpp: bump to version 20250127.0")
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
