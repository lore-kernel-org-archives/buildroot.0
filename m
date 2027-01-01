Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ED0606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 12:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DfGHblaS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00E7940A22;
	Fri,  1 Jan 2027 12:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-4KQ8MZk9zs; Fri,  1 Jan 2027 12:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2249240872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798806298;
	b=RoC4HrU4XSHCwriKhibS6WcKPj/AZ0ulT4eZkI6yMAZk5DbqDBLorE5Pxp0u7dtxHP0h
	 tgBWuDhdBTlA1n071mFQWXnqKgVTXaQH4dJjxz/KwY+8B6zEKvb/7EHsY3G8Uv7yWUoNo
	 zHkGe9W5ldl3ntw8a1is376pjsoq/1RR7LjLzboeBv2+0AT+MIHTqt0DvivbLrTB/ekpA
	 4nwOkICGiPQxCRtCkzPQ/kx8yQhB6Y9WBGSEAHeYD5zjJ1H0iST8VTVYicLzpTT3nHHGS
	 nDxbhlYHJY11T7WLo83wQ0DueJS7M2+wFmmps1ujJAQZal/37oVntAckGD6ZkwA22Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798806298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=FWUOm03WZW0P5NApYM5DBxTIsYeuhnJXhlBqliVwxuU=;
	b=LAZhnGQaR/F82IQy/iDIg3Q9zCu48/9nZQZoRXcK+wNZeUX0JubPLefJdsLCimCRIReL
	 aUAGP8p7xkP3yoLHQCs5Ugb8yS0NcSZFGvyzIzIHji7tnlehBZaEI5fJpxgyc2makwuW1
	 oRgFGf+Hj+GfpmeeO9tkZoYE+uijHG9Zyte7WjnwmFYm27pY3osU0ku67ppng/vObevsz
	 +lvYUzDeoWkJSbPCPLfW1qLygx0ACXUJXJ1OVlzd92oSxDp2x7K9TMlnbyMOZNRd0BqYZ
	 IqA1uPb7pU3xJ7pQ5Xj+oE9QkFgXJ5Vw7zC5Ynp7So4EFVaoIdOuBueHnm53dzbQS6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798806298;
	bh=FWUOm03WZW0P5NApYM5DBxTIsYeuhnJXhlBqliVwxuU=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DfGHblaSkveQ+tVkfh7RygdQmHr3MUs/DALy5mR5b1OVGr8mcjjAAFSEvYwboZtS1
	 hSxRlAFw9kBZ2fcGEhFN/nxJu5V74GnKWBZtsQ2CVGdWHUSaTBQg18jNMeB236ksVC
	 gFV+avNUkyo+NA241QLAaLTrHeFFiQKFj3l07PBHV85bOdLc0jp0Z+syxuBSN3Hx5M
	 NIoULr8piuHQy0IaVnGJlSGIHaTUEcbvfU0Lqigi+2Hxof5DPAAdXeNkaXbn1lIFUE
	 EPhWHxPKoOS/3ijkylMd1C6IOjbMzTBisjfJQPChpMgBNvLaVPppCrGlq8cGai7rdZ
	 w/aIbOisB8/OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2249240872;
	Fri,  1 Jan 2027 12:24:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A82076B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:24:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C81280BB8
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:24:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2d65BsGMousS for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 12:24:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5EABF80BB4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5EABF80BB4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:24:55 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 4BC5278034D;
 Fri,  1 Jan 2027 13:24:51 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 13:24:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 13:24:51 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
References: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <1101cc9e9ef8fdb6e5975a91969f177c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/3] Config.in: add support for host gcc 16.x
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

On 31/12/2026 16:00, Thomas Petazzoni via buildroot wrote:
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
