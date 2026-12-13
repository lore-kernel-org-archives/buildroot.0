Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E8C606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MwxTCFNL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F7598098A;
	Sun, 13 Dec 2026 21:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1SqWrpwqzCTy; Sun, 13 Dec 2026 21:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D936C80A50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197206;
	b=prGdIQZ2YvsBIQvPW+wq/pwWYnLw+yw/Eg7+j+mthtOUGaNS+QkTNFse3X8sAmU+XxuX
	 LNHVTcK7NdPnQaKBw9YiFrSb8EU1sCngcjRDC8SwY0LFzZqP+5ah3vlTpkt1GvGeMQw38
	 HcjHbHSXAQeOE9awB3sDaKQIfDJYariKbAJbS1GWiIiIvikheMMuB4SfrDVfnw+1/u7t1
	 HythsI7CZ5zKFmBKkidx5LYZpFJzhrcrpj7flxOYZBPi182AecxZ1pI44RlkHE5gxMXHO
	 W3T1iOE7/xr2xOoazQLaikUvdL6xZy+vy05hv6x95Ef/yJzFk8zZ/7TR/era/r56Zcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197206;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=n3tlpN2npmNFnCpcNaHL0wup5+GgoJjuXyv5hL8qrhrs9hT6kC0vyEJrvg1xOYPaW/Mp
	 xPZTnUFM6Xt6cNBzo7Ulp3T2aNrIRs1aoL0ZPisQ5EPHki1Tfua6uwDc0B8Q/KwSYxZ5l
	 +6I4sb+lMv8qKDVsaC7Sx6gqwV2jShUDQc120z+MzS5SOiPc4m0fEIxhf14f3oGyU+6sa
	 6SNvZmw5IR2i5JFikXY83/Ulcvl/YDdFAQ9F9dVK48rh7av+BuzFVE3LJ/ODW1V8hppI+
	 GcIC6hM7UpDpgnJIS4exSleT/+iBAPdG7uAVXh/FXnb3tVSrS1lIgZjMsEqQQFmgJ9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197205;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MwxTCFNLpkeJ6Qneuumwmr2dqs3EzmByahoG5arkGGJuvB+S/mvGLGfU6n+ytAfz3
	 Cbt0HFHG0I1Bp434zqptbGjpw66tboZZj0wT9v0+mbOGHX78F0Sd3/ZrDGldz/jRdV
	 bniKJBS/AmTaTsmKHh7ZEIXC7hCxhFpUphNHWeItiI5HHyB2I56bKYSHOGttF+5uK5
	 tZiiPqP62KWNmJpkwH+pDQhafwe1s1Wg1vzAoC+1DdTRNhADcwTgKeuUNvvzdyy2HZ
	 8T9fTN9G6dKiqBFyoPfwDXcuEKHEanAf7cztLWSaFa/7QFOne498w55z3JkmITh6NR
	 j6uch1uz1ay2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D936C80A50;
	Sun, 13 Dec 2026 21:26:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F063372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 604E1400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 54hwpYHCBRR8 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B4F0640087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B4F0640087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 061965FFB4;
 Sun, 13 Dec 2026 22:26:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:26:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:26:40 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-26-james.hilliard1@gmail.com>
References: <20261210223840.3536640-26-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a144e98dfb97b6c26cb18bb7cf57a38c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-pysnmp: bump to version
 7.1.35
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
