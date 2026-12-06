Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB03A606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BhajweJN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 831926069F;
	Sun,  6 Dec 2026 15:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4xMmYVsuGS3a; Sun,  6 Dec 2026 15:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBEE760690
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796571223;
	b=tYV4O2qqUhI7zOHQrt3jqH7mIOCz2rzN5rqrAgtGUIxSU6WWfqBZ358T7h+D4yp7BT8D
	 TuqF1s0wAQOKeIbrQGrKx7MaBnKaNj+LukIOrdvcNctkk94psv1a7fJcWKBox2LGUPKfe
	 vm38rrFYNMmHA/i2T+suhNNle+ytyYFqa2/HZBDKQ6gV0eGBLiizu/nNwNzh76n07l9K8
	 0GaE0hgNrM15GGIBeKluURaXWVcfCfmZdmN4A39YIKL/iTZl6wt15Ds4TrMHjNt22vbse
	 XdnP1WAX2VZI14JCJfI0MG0hiHnoS1g/PIAy8Peqr4FMlb5sRmdKXiDKHb/klR3OkwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796571223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=T4zlockrH3c1qmZuvdHvNEe1Z6/0LOCkvkRNWkSNUHU=;
	b=qBlFoyEqVWUWzCeiyzRDsRyzPNb16xZlUFtIWAgGqHUm3L6gal5jeGMkICiTyr5EKqRK
	 JYjxZq9W52ZFpjXTMyljl9LyIUTs/DBWFEowuOeV0f+3bY6LwjHkVYdCsB0gnzbE1MgPo
	 OmKvJ/xTd4Xpb5s2pRAMzIpfykHqnNWyeosPOCApYf+XJOcXg2cUEnELLLPr8BPhvQims
	 GAmdpN12uwNWyRDx2fCsaTvva4Z0n/RrdV9xyseeppjCV72LRwh+Nu/BjgVj69ec7g6it
	 7HORxlFFWltNdYSn9kNrSHVvTQwZizZkjrJId9mbEAOyDYV0aRNMbH1KGhw2zurilGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796571223;
	bh=T4zlockrH3c1qmZuvdHvNEe1Z6/0LOCkvkRNWkSNUHU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BhajweJNkXrsZ4zqRbI+GrUOwNAJC9S/FhqojmybEaA2lU4iZQryHSSar8EUYySdy
	 NuTyf6/JH0NkBSKG0WcN11hqDZHoPkzYizR62ewqTmb9EG6z8VXqSvMiG6WWQ/+OBw
	 l52GnVyV+J/nXnfjTPtP3hvz+P0KEUC0v2xiM5UpxdO7qVurb0LzeStRpTlaoKmW88
	 xdNdvqVOIR4lJVLcbX/qB1vLDk1UipTWAhajBsp3kiYK97Ys2YqakP4esO2WPe/vji
	 BsBd6RUXJIopqjV2+BttJvtvpIKjR9yWw6bbSI5+QL1rn+M3gU6ThBc93bzpZTswiB
	 t/umJ8CjpMnsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBEE760690;
	Sun,  6 Dec 2026 15:33:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F5AF2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:33:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 454AD406BD
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:33:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n1DxmF5vu-tL for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:33:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42AC94069F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 42AC94069F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:33:40 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 5B74F2C82410;
 Sun, 06 Dec 2026 16:33:38 +0100 (CET)
Message-ID: <ca81bb29-e19b-4df7-bdbf-dd2107d787e4@bubu1.eu>
Date: Sun, 6 Dec 2026 16:33:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Eugene Tarassov <eugene@largest.net>, Norbert Lange <nolange79@gmail.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-2-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-2-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 2/9] package/tcf-agent: fix build with CMake
 4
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guilio,

On 12/5/26 19:02, Giulio Benetti wrote:
> tcf-agent requires CMake 3.1 as minimum version, and CMake 4 dropped
> compatibility with CMake < 3.5:
> 
> CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
>    Compatibility with CMake < 3.5 has been removed from CMake.
> 
> Pass -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to fix the build failure.

This has already been fixed upstream (by Bernd) in 
https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/f50d121c8a148978d43384c6ac62e8e4163c9d87 
which is generally the better fix than doing local build var adjustments.

There's also a pending series from Bernd that backports that, I'll take 
a look at merging that later.

There's also been an attempt to update this to 1.11.0 but that had 
issues which Thomas noted and the submitter never came back with a fixed 
version.

> 
> Fixes:
> https://autobuild.buildroot.org/results/944/94477eedf25e451dfd533e2ad2693cf043a55f7f/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---

I've marked this as superseeded in Patchwork.
Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
