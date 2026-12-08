Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8378606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 21:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E8aeS4JT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B83CB40536;
	Tue,  8 Dec 2026 21:27:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id md3wAzR72_ow; Tue,  8 Dec 2026 21:27:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7D8040538
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796765244;
	b=rk/XqzFFN5kGCvE12DHMkBxr8wirQpu+RKH7DkG2MJHmq4zPI9bdqMLBid3aaRxl1Xh1
	 D5IVw+j0KyPlKniPyjB/NnCoLJbU5cPbB3nXhShwvElMk0JJchtNd7qdXNVp257KaCMvF
	 JrUOsEYQWIM8H7xwSxnEU8UxrLmQFRu+brLC/5bYKoRBlOQB+nMTiOW9xpisHHnwo+qXg
	 ACFFtX9/WknlDU+pvGPonx2wQ1ojXg2YcUWBZR/p5xT88DXzo9yRhOtARhD0ApGbQ7mcd
	 y0EyPAq/tEMrQputWSjxmZrI/lONfo8cW56jwPC7/uK8nOs/yaY0oR8QNWpsE3egCGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796765244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=YlwOPTUsYpL3lOy9dyUVpD9rdYjo7kx1lwzuLGSysOE=;
	b=RGyMiDmsrcvzSz4U1/kSWcIZliWYPHcjrobDE39C8mVMWEpc3taBIWIaqN0aq8fSxGTb
	 yf8Bj9uDZ8BHl4IXATEDMIYJfum9oxSLk8ghczxE8yqYbER3PlXGf/KBCbvr99kwYB7Lu
	 I6hjoG9MAYTSqx/Xn4se87ZwNHuzjQ4TKGNWUIpAbdDrswnL/wZRtsgEC56EFxsXZV6+7
	 nN4y63/K4jyEiymx259hneCpcCbGqnCZ5Wy/M1iqCVMz3pC9ioZVAt6rB2vg/TAHMRNom
	 cwb0I2mD9TUfAeQ7asqlqSRoBtZGsJHoj5UDwuLHpNMHGnk0d+97ickHj4GesEREPzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796765244;
	bh=YlwOPTUsYpL3lOy9dyUVpD9rdYjo7kx1lwzuLGSysOE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=E8aeS4JTqS58snb9T+IhxNa9ruZQKTpYZTzeBK56DY3d5eFZ+cC81jfw5MJdlT6nu
	 Eh+klFiGR2erJLe4MNwOtfillVESnWbhTTsPAar+ym3un283kx39zkhKwnv1C5AuSm
	 DQnwHL7DJmYzuQE+UFLPnl2amermUrnXCmlHv1LGVcNAqFtQ2GLfyr0NqTvPQ3i9d8
	 qnTZk02aQvg+puIsUfvfQT5Wh9Qpsi+WdXfWGeNhEKakXgIJ9luJ9Q5fmVzepU8VDF
	 uA3BBW600TR7Kic5j7WxBhI+Ch6RaupM8rYTytgpHA0l4Y4GcCXUUN3CVN424qAG0d
	 TPbpdIkOSLRtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7D8040538;
	Tue,  8 Dec 2026 21:27:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1FFA18CE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 21:27:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C340180C7E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 21:27:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TOXmyRNbYVEg for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 21:27:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE04B80AA2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CE04B80AA2
 for <buildroot@busybox.net>; Tue,  8 Dec 2026 21:27:21 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 962FDB0055A;
 Tue,  8 Dec 2026 22:27:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 22:27:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:27:18 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261207080333.272963-1-francois.perrad.86@gmail.com>
References: <20261207080333.272963-1-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <0ff24a5eff92f71d8c3e8fd68ad4e609@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/perl: bump to version 5.44.0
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

On 07/12/2026 09:03, Francois Perrad wrote:
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
