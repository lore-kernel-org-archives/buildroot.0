Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DB6606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 11:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dHxeoWbY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F05640976;
	Sat,  5 Dec 2026 11:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id saHibS3vrM3P; Sat,  5 Dec 2026 11:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F1B4A408F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796471938;
	b=Dp0JBpkrj5RGasopw2q+ssKvC6dwh7D0zi3+cZgls8TNnKiSA1hp72zDAqSCDlf5GEi8
	 lZxQi53zZdOHvvk6sxy0zm3t7EfycrRWWqQPle1u5mzrXdz4qnzBASAcYRWojCInL7xWF
	 vie8axWSBENLzRU/uHTURWOBiiK/Ru78531KiLD0HmdEHB7feNX0bwkiM+FY0Jgwy25f4
	 1xEQn4IJUUJiuKdl2sar88a+LK8dFomfn6trewuVKhRfFRAvgEYe7UINIjCBBxXyiv6RG
	 VkBqr/zoegiW89vIDcpeAqdsj3ZhkLKeLo3aQuHUYFR3rV44sqUF3s8/3G/tW1JmEqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796471938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=EdmfmIJj7pKjfmVIuydeBbZ2UlgIAKjblBX+8ytYGgQ=;
	b=eBeVcarZK3pzWu13gUPHmttpP8RHSr9x7hKbC3391/oiCGO1W9ohPH28FqCoTcjTwV9h
	 Y+nU8K5NaTiG4LofyJRSJYdpHub6D0ly09QnroYW9W+Ow+4CjMT3nWqG+TH+iVTNqaZyT
	 ZVfjMRGoNwhp2sWv8wyXE6NlgojVh2s6W/x5aiqpcVftO9ien/YCviOc94DDqXxxc16X3
	 p5H/SFN+FyJj8mhtHNY4kZighcn9N96GRVSj6XNyY0qRNDSXJlWSnH/xBq2TYfqT57lfx
	 Qd7/cifi7fCQwP6i5xgO6KJ8bm6HTwC10PiUQyUfVGWf3u6J0kK8kF7CJIMi3sMdJIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796471938;
	bh=EdmfmIJj7pKjfmVIuydeBbZ2UlgIAKjblBX+8ytYGgQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dHxeoWbYhvJMQybalQzXl+SAnRm2258J7i8PE2Yi/w2i+8QTtgEFQ7f49EWraSx1/
	 v7SSXbN6+sUyPsUfmxlXuSKNGRKREY0EW4B6l2WaEOrrZwH6cIlKktS/ttnuEHi9mu
	 8jzDwB5omT26kVmhTpb0YNzbG9GVZmcik2f1m6Wc8yqzsL0g88rz2KR1x65keh3rmt
	 312VCMCKor80ArsqODc4rfgBqvSunH9Wyyuaw4O05qSIW+9viPAlgdHMywbI99dQ4O
	 g9TrXz9wRMiFLDb9mJew4bgmRMsT8Pva9t+LLw7qi/rdYPTLnBwdZr8lS9Ldiz/jMV
	 3xKSQSRDS8QFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1B4A408F9;
	Sat,  5 Dec 2026 11:58:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59BAA2FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:58:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F1C140072
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kk2-XOv758Jp for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 11:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 05F814006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 05F814006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:58:53 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 1B38BB00571;
 Sat,  5 Dec 2026 12:58:48 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 12:58:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:58:48 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, =?UTF-8?Q?Rapha=C3=ABl_M=C3=A9lotte?=
 <raphael.melotte@mind.be>
In-Reply-To: <20261201023618.1875364-1-james.hilliard1@gmail.com>
References: <20261201023618.1875364-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d61c81c60b23acd0d2b98027e37039ec@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/python-botocore: bump to
 version 1.44.15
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

On 01/12/2026 03:36, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
