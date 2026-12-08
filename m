Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD075606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 13:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jfu4Oifu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86A9B405C4;
	Tue,  8 Dec 2026 13:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zodSy-2JDUim; Tue,  8 Dec 2026 13:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BEA0B40637
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796737428;
	b=faf9CqMq8PhJ5WEt+8Cjq+SOZjwWcmUI8brN0Pgi5pBPN1dZMgO6/sYusbrA9U8hN9aw
	 aaxy28LnKpDlXiht/ElMpsy6ojkik0bGwK1STDzZSSsfSL839NfyYnWVDfmlL44C9OjYO
	 9piHhpnfh1Unq8U17jF35bx4kIid/35iFDhlce+yYvwGLLRbO1r5aouD7PukeibJHs3AD
	 iqnB8TRmobBtSSkaA/FoRqVc9x/umqV3cZDObwDJT7gtyRN+i+q4i+P0yYMcGLrlvWh7C
	 Mjl9TttimDSs8orbNPel0ObymEar8bVOjObBVm+r7z/bIfvXjQc+XtqxNBw3rJAhgtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796737428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=O0zZXLHRW/5r9jxJvuLxDEEJ8QgozPL3wZKeVRSE1RQ=;
	b=lpOKCMG1yU/kX9pHpjPSBBg5eQC0qlzjN6BkNbbcw9yKxtWqPee9cH62Xks/pd332y8E
	 e5gG2CeCLwBrKkTLw9A4TdOIDlGNRqNNVMlBR/xejR4jcerA9/gvG3kjmJNcezO0qRUbm
	 vb99BD6PLJuJDqd7qsrpQ/CR6ROk3/HG/NZr9hXv3XnRjb3qIXOpelJph1CVogisiVR2+
	 mwf3B/wyVWNa6VXVjWfiMsaGsIvlT/vcZCcQS4BIFuexzTSo+D5d4sQSwq8N5zSQOWRE7
	 XJ8dmRFi7gLGjDep6bG3jzYDYPC7q8Gz8dRK11aaYiZ/CDGWXkhO0sh6GJEi8weWkdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796737428;
	bh=O0zZXLHRW/5r9jxJvuLxDEEJ8QgozPL3wZKeVRSE1RQ=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Jfu4OifuDZDCdm2jk5CLOT7lsZvNQSTFBrZ/PBGUrIdHyJO1d0yDUqpfOywyFV9pn
	 jjSN6BVAv2eriIMVaTLcJ7+78NtVe7BnU0Dq2sp7DCMEtL42AkIrrNJb41Q33lSeWm
	 NBFl7TRIBxtijTuY/VlXxU6Ksq/U4oRyV1nAo0za1P0kQOI3LcHXIWsXjBZpr7mexP
	 evzc8DOAvjHBAApUnPa85/Ns4ewyhi6jqqXJX5skIEVWD+g3spuUgkQWQ+nsCaz8WP
	 pze9m7EnmGc5QBe0RIY6y1fFGj+pibLmwpN/QCz1YO9ZDBXEqeR/pcDz+XeGQ9px3m
	 i5kHf+bZQhmqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BEA0B40637;
	Tue,  8 Dec 2026 13:43:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F41B1317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:43:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F160440637
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WrSdpZl8lqWt for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 13:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21DE64062E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 21DE64062E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:43:46 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id EB1AA2C84F8F;
 Tue, 08 Dec 2026 14:43:44 +0100 (CET)
Message-ID: <98ea9221-3c2e-4f55-a0c6-05fbb7df2bd1@bubu1.eu>
Date: Tue, 8 Dec 2026 14:43:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261208064232.54542-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261208064232.54542-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/sqlite: bump version to 3.55.0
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

On 12/8/26 07:42, Bernd Kuhls wrote:
> https://sqlite.org/releaselog/3_55_0.html
> 
> Signed-off-by: Bernd Kuhls<bernd@kuhls.net>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
