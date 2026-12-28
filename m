Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80474606A68D
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L55GZVnN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E9DB80B7D;
	Mon, 28 Dec 2026 09:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SqT4AJ0yARo6; Mon, 28 Dec 2026 09:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9DC8580B89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450884;
	b=rv7hg63JyVBbKVpni5e3dQnUXNGNftaACnRpxnkovZd+buDMiKGMoZKJZmmuSTMGnlcO
	 OPCn5KSO07W4ApLhkW0IbcUFd7i6bu4b2XdCmhBDwmsoxggti6OEkVjGSGns8H9eU5Cmm
	 +xUB4cGjHFvhFaQXZciX6HgsS2IV51qaZwoBm2TcmTAfx5hvewxnCTDT+7WXk46TKgbpJ
	 TBcRWyGqztUkA6Ndr5dVO4G7Z6AysWpkRHLNIrbKpK+E+LMngrGimNYve8otCDXwfmJRR
	 QdmgqIWG9/HpTwferWMaDOcuMyB0D1AHFRpOkuwjo+4gvtTGv4E38KaWrtIfnWTFi+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450884;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RJI8uWkv+Aayk3a/e3zeiyCYzJVVDObfIPG0jpYbI1k=;
	b=QrQJsIApxp3p1b8WOQf0jyVChrzVIl0hUdhlC1NjPUeVwLRUR2skvRIKoMDf9FjleyHX
	 hBs6et+4BdK/nT5WXle93EQE0SiMopSXwWwp0wcYt7RlkoJQXI7WvScK8Zv8nhVB6L648
	 bfplG1fyRDbyo+Z7+VgDEc+Hp8IyhD9+g3Ff0huC7dhi+5+v4JJ1qGpFWSBqRZJBJbBe0
	 9x/L/Y3/RIywCpxTi7XQcGtA0JvrkMD9CHoo6fXuhQboyW56+wCj6qfVvSyOa1GO/8mpM
	 S4wrSUzqBYxtC3sZD/eIiEISbws9+mLL4O7TJR5dx8/BNdou0tSYWZkZsJPbFarl1ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450884;
	bh=RJI8uWkv+Aayk3a/e3zeiyCYzJVVDObfIPG0jpYbI1k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=L55GZVnNEax+z80zNuBj3kmj06BLy/0LPpHJjgK4XyhTdCNZAEowrZQTHAWwu38VL
	 UrIu6rEfiNRlqV436NzWWqxW6v0m/AsF4m4gjoFVMy6CzG0ZlNi8K4pmiZ6dVAPzy5
	 mOjHmx0RwYX5eC2CmO9SI25o9gnM/2tHxKqjZFolwTYpeMhyfaBGM5qNENdw4LulcP
	 +IkGCpmcbuwpL1/TVQZr+Tc/pCcw5yFWFfy+8V9oQLzMqKkNDfCR1yiu/yQDletE4h
	 B5pM4FM9O/mVQHlaNg1Zm5zVkIeqHBw3nK9xN3AqsOeszqE8R/PydEfOifqawTxiTq
	 mFcl0JKcbODEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DC8580B89;
	Mon, 28 Dec 2026 09:41:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C458D1A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA2E580B98
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id snrw7WG6xroe for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:41:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DC52A80B89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC52A80B89
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 174864E41AFF;
 Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DEF9160776;
 Mon, 28 Dec 2026 09:41:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D5D8911550051; Mon, 28 Dec 2026 10:41:18 +0100 (CET)
Date: Mon, 28 Dec 2026 10:41:18 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jorik Devreese <jorik.devreese@barco.com>, 
 Thomas Devoogdt <thomas@devoogdt.com>
Message-ID: <azIuuqdx7GauHVS4@windsurf>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
 <ff2eb8ef6a54f2559fbb048a23f6c8de2828b31e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ff2eb8ef6a54f2559fbb048a23f6c8de2828b31e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 7/9] package/sema-linux: fix data
 corruption in the secure nvmem driver
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:18:10PM +0100, Giulio Benetti wrote:
> When a write to region 3 is made of more than one chunk and the last one
> is smaller than 16 bytes, the driver fills it with the beginning of the
> data instead of its end. For example, writing 33 bytes stores the wrong
> last byte.
> 
> Add a patch to copy the last chunk from the right position.
> 
> Fixes: 562171bf8560 ("package/sema-linux: new package")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
