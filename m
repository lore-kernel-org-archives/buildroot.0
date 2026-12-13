Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80346606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 11:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hTMInCiV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FB1D80EFF;
	Sun, 13 Dec 2026 11:22:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHUwXUUV3boR; Sun, 13 Dec 2026 11:22:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F83180E95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797160935;
	b=A7KEKzfuGaaK3a5imVpAanCYRkTknrz4HYDxxbK69DIOhe/1kmxMH+REhh0ki0E/nH/i
	 IU+0k/nGW8eKKUVt+RM18I6p90qJOVRfllKXVgmgCciqIcs03IQB4JH+gJkWPPTv772Lz
	 A83hTy9fggP4KIekdUXToUqY+CFFi3N5QBQMfDLCbqHg40Ydo+OL29YX6X0XQsgs3X/lp
	 3wJY7tshfNID3NSLk1JEFhAFY94/hVda2QDcXVVFtVzCjFept1gk4VGMPcWJpGpsD5z9+
	 tLk9pP4YlxyfiUbxW4myKqbAnXT9BOMJHfk1tMndy3E1t/zA/8bIu0b4VHr8oy1gqNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797160935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qKxZhZujAy8qRwFyx5H+NJ1NE+7UkRVwXHhO1zZzJRw=;
	b=fZv1LjnEO20UkypTohFf/wK9NzS9ZVvRwEyakyjTnmxbWuuyg2Rx4G78Zz4dc+lUuj45
	 JcBaNbC4duHEl8WjIGoYL2NtvOgAqMGJvV1QtimS1dFFQYixrtu2nW5IajjEBwaZMRQtL
	 36MpbUc3FfKkhB0lAnDPUYeEr2E32avJ3my7Q0xIcK6R4Cv+GjxCyB5znqRI3s17RRMBL
	 sh8YE5sfwPPhxYqsPMVS5PLKoQeYjDyqDmR99Ha9JnQwDOeodfx/0Js3DkDSyZCf7ALHM
	 shRL3H8c1mP7g22u8UdWKUS7tiBP0MlrHyLCF784hWrXbpEOtAjI+QdiDJkOrM0ZFrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797160935;
	bh=qKxZhZujAy8qRwFyx5H+NJ1NE+7UkRVwXHhO1zZzJRw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hTMInCiV90QcIYNjv+6BOFDGObhCn8hLauD63trvJmytcWOsfhE6+66gStmUpYLIN
	 R8q1csbJ1tcVA1fBcfNLHJUlJFRY20C154J9Ukfl+xgbDY5u4AyrI6Q/KIdhLcPTBR
	 8CUx/t/xKrznCdQU6dh9XQM0n/AgiId5CFfBRZCrF6s3AFAg9LWQwAHfaGjonpp/te
	 E/X7a6Oe4Hke+9jwuMZwHc5GPP7iR6jDGUTD2Ex3yzREvtKJelXe/gq5eqMdHlKTBh
	 9kHcNa0wsD6mrGSn/KyfQM/ypkyPE/7W1Uj/jgIx9AdnS8mdKyzw6fPx/wKS56ti9a
	 nZ1ZNwrfz++4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F83180E95;
	Sun, 13 Dec 2026 11:22:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B37D292E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:22:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9961A80E95
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LHwFWLaGrPLn for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 11:22:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6026080E16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6026080E16
 for <buildroot@busybox.net>; Sun, 13 Dec 2026 11:22:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 5D61560136;
 Sun, 13 Dec 2026 12:22:08 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 12:22:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:22:08 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261211123759.15815-2-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
 <20261211123759.15815-2-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c23f3516c40a636c529d6340d50c8c47@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2 1/6] package/luarocks: bump to version
 3.13.0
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

On 11/12/2026 13:37, Francois Perrad wrote:
> this version includes the support for Lua 5.5
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
