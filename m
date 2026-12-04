Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7FE606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DIaLSVzr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=aDzEs4Gc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B725640AF7;
	Fri,  4 Dec 2026 08:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJC9ew2C0Wq8; Fri,  4 Dec 2026 08:32:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07C5440B15
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373150;
	b=qFK/CgG8a6boEfxs/xpPp/D9CbaORFaqtkfoB7qRquVddzqQvZxz4i3KPBq1boUbEymw
	 ImvCjpBNg0nOpaqPoCE+KRKO49R88hUX2pSMvFjYq8QmxQqolDyUnfdGQAasIDdENnezN
	 rkp1qpDP/dFalxYcJLRDdkfH/R4q28aDo3HVYUjBM1c5w/3Bvl/C9+JinEpipiJ/5rq/j
	 Rf6FHRADp4tzDeXNmWkzVeJRxm/68R1tl3npbMCH5majVGlqdF88Qp2ZiJI15Gm0q6ckk
	 vIgjxnn/stgCrg6PASZxcPbGtZgE/vmFARR8dxNKzvt5HPVf40wpOalVTocGrLyHzAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9yW0E8grhOnY+asWKZ6RuWCVI/RCCEGJjt2aIFFMbos=;
	b=CCPs/b3n1uniobRwkRoyRT0xtxQ/4lT0OET4A0++ldQnXphCo0UiITtxbKeOKlE+l6cR
	 hfhH1CUL33nNTM6F4ZOyTE4sjleTrkYcyJCsE0vih3MpRweDFQVlt3UumsrpUgeHRpsru
	 xmGk5GxQL7FZAwhE72NICoXenxpuqiMnHp5y8TT1bK3o4dKvMTx5rVqHBD8KlE9Tj6g/z
	 tHT+lzymy9GJmfXsMwREz/ujq3o+QNQ1XKGjAYaazgTAoGFNoSzZJb6wCH7d3zVSwTL/H
	 1K1fJc6GIg3jiZgLCxaAeW4j06fpN+asDCy288zW8aqsbOLGsRgV2F/n6hD1b3aDY7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796373150;
	bh=9yW0E8grhOnY+asWKZ6RuWCVI/RCCEGJjt2aIFFMbos=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DIaLSVzr29gLV8prmLfqIZxEqpCr1nG4/x+JGCPLN4CIEFTb10sMIi7SrbmfLNNyy
	 HkPunlU7DFt0nb+lb2sKHoXYfS4W1dgn3M+eZ5nu2iHT0xPMWBqeVjE60E9bYh7G41
	 nKT4khYPjdFyb9mofiPlAi4FBfmo5M9+z2zB+to/9ARBvR7r5b06WQ3MxXfAL7if13
	 Mt2EvvnFk98DS4ZKbe17iqEX07qNdbYyUS0Jv1bO1KugGwvhw1kJy4e63P0szVl2qM
	 jaWhYuV/dtPF7nTGBtob6SnFYETgyoX+NO4GjDJOm8iLkmrwUYyqnRbC9n/wRP1JIj
	 kbfURrHJnAYSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07C5440B15;
	Fri,  4 Dec 2026 08:32:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8CC176B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B966F85674
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KX1c7OQ0HwOF for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D91BF84F4D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=aDzEs4Gc
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D91BF84F4D
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:26 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=aDzEs4GcuQsGDrXzAR2VyQYJw2kpCM445dDcNiszroNXZ6uvn0I0H7vQ4J59d0jSGDa90J23XHN9cSwSrQ7ngNDlxVYk/cRi82rqoj3zubpumW7r5ha0Ll9Mt9Y+4eE6FuxCKMd9/jaLAq8pJgNyXwrhvJUW+0zFerYtMFcAmZ4t9ZNxT6JYaQVpABETK237EhZ9jAnrwO8bcHTmaP/K56wupSNJzz+s9vXfZUrA8x1dBw3WWt5lrTr21B722J8hPflkkwnBz417xIhKQWrBCmgwzDvROcaaIua0oVigGwxFmeTM65olQdPyvrMhhPFxLIvZomtpmi75TwCvxn4g8w==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=mvbMtCqNHwxxusACPm50zm2Y1vhN+6n3E4d3RH6t1L0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 261949067; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:32:22 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOiL-000000092x1-1klg;
 Fri, 04 Dec 2026 09:32:21 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201182108.76365-2-bernd@kuhls.net> (Bernd Kuhls's message
 of "Tue, 1 Dec 2026 19:21:07 +0100")
References: <20261201182108.76365-1-bernd@kuhls.net>
 <20261201182108.76365-2-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:32:21 +0100
Message-ID: <87ik19la3u.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/3] package/kodi-pvr-waipu: bump version to
 22.10.5-Piers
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
