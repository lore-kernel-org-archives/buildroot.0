Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3559606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H+8BBXUq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87EFA60BA7;
	Thu, 17 Dec 2026 23:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cOHjQZaeEF6u; Thu, 17 Dec 2026 23:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A8DD860B7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551953;
	b=Lq8lq8xGLqzse/zTiDwMhlowAvX6mezO864ejn76YrVk5wv0/5rwV6pwvtopeO1cLwrn
	 Y/qgFrDG5+IWk+KbX1veLVRMWQwSLlwNInLo8AgVaYznnOZBy1x0BC+n2g0qt3hn6hWUq
	 +2Z1ZhOgfTcW3DRQ/qB+fvjPz0p+tJa7vwl9oVHAoZAqYSvfDCjdFp56gBcTqGRcuW4yb
	 HNH5/aN/JmYca3x8bIqOWf203H3tHVah1gzOVqkMPswLiNRpY2AzPEw2PglaNRK8tFMKT
	 1WWdE47hr6CK9pF3hqO0Jmm8zFt2q9Zfg4pA+sMMhPoK8ALmDaiX1i3htlIauOjDONw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=buVszzLm9Bu7ewVoRR5xSepcQQnUgVTitpJiTKoMnLM=;
	b=RcBURrUMzFD4c3e6qZwUmHMtsbIOb2O2vaEV7F62zgRWwBCKQkVP/FnZe2TqXrkgqfzG
	 cxtJ2IlfCslPkJ/AxmZpMNk0SF3Zuuj/QcAuOONaP3ZNUJP0aYEw3DyMwhDnLndW1M44U
	 8/pZoD1sdnJEMiH1Mxjfc80JSxtJVuQGdXsQMXJzwLi0ZwBg9Bbez1zOba/Vo9qVJU0+O
	 RExeTk1fQM+590T4G99Vav+9IhlWJPywijCJ96Lf9ETLSpNHXGRbAMCzRKo7ll3ND6Eqv
	 RJOvsyLBz0cUsX9It5jx1zp2b4V70+HxcBZkzqt66KDGBmZX6MDIZNXCbT/ranvraOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797551953;
	bh=buVszzLm9Bu7ewVoRR5xSepcQQnUgVTitpJiTKoMnLM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=H+8BBXUqgGuhT5pmXBLEzr+gL4GWDZUULyeuoly+Yu1qcffeUTVo8cNPkrS8LXrJr
	 +X+d9RSPKw9xws40ZYD8oNO07dxXA9Npe4cHXh65l/ECpbe/x7790iA3SgnQ4gQiE0
	 kPkyQFwIoTae8EZTx3i1GfUiMyLRVbQFk+X8RQOxgqtBghtkCloG7B/KpihqyY1wQL
	 Ynt7/Sd2OsrkwXcpp6H+AFVVwMIcRkxxpz8uaWPjSsR3xh9w6WNKqlUai3WIt3YkTu
	 lawILMGJPhhkVg0+OjXOF2HUkKMJd6PDjqVq+y+1vpKSpBvxE5xCsIJDKUPXvhaQFM
	 F7OgRKxG/7LnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8DD860B7C;
	Thu, 17 Dec 2026 23:59:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F1771BF
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C52860B7C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mLkIgJzflTRu for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:59:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C93C560AC8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C93C560AC8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:10 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id F16CD2C85782;
 Fri, 18 Dec 2026 00:59:07 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Thomas Perale <thomas.perale@mind.be>
Date: Fri, 18 Dec 2026 00:59:02 +0100
Message-ID: <20261217235904.1274738-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217141106.3464502-1-giulio.benetti@benettiengineering.com>
References: <20261217141106.3464502-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/bind: bump to version 9.20.32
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 15:11, Giulio Benetti wrote:
> Release notes:
> https://ftp.isc.org/isc/bind9/9.20.32/doc/arm/html/notes.html#notes-for-bind-9-20-32
>
> The release tarball is now signed with a different ISC key, update the
> comment in the hash file accordingly.
>
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
