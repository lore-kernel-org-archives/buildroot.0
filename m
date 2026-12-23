Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C48606A33D
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bgo7uBOm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45C9180FA7;
	Wed, 23 Dec 2026 18:40:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y0tgYbzxv5kg; Wed, 23 Dec 2026 18:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6823B810C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798051227;
	b=JvxYWern+t2hFzZLKXOydL7IGLlM2G6TEesX6LXS3ob6BP4ancZPHbQSl+BfruYkx6ad
	 oquKjqEMY1g/41XDNM5D+Pg2jx18jAlSVk2IrWwnkGTI36dKdtRix4Gh1HERJ9aHL+kqf
	 9oN8zsB2Lf6sn1d4KgrA5winRn9VWjHR2hu0+g8Iri6Gs0+I2HeTZflXuXhpYp/mh5+Ma
	 0cjPkc9d8NzcnjuQ8WRZm21uWvaViQn8F9ujA4oa5ZpEELkiWBMG2kC6ceNP6joG78xfU
	 DhBKn1/y178EH761whfV4DiaDz5wIMlkRXlSITs9gqzn14ldABO6gPbZ2fo34HsZcHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798051227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=iNXHeSLP8lfkmLLar/7FoVtuU/hQdWHLeQYsz38UOfA=;
	b=XhwVXf6S0zX8Dt7zedj4JRYApHxvWv3RiZuoeSDl+AVjmTkLoJkw5yX64O/KC3iymYJO
	 TDaBcc0bbu4QQzYLCnO0jDQ9guX+ea2f3jgEWju1nDi8BUzhxaACvfzmY2kHsJKuasTwo
	 MV1n3n4037kFoTY4HkcXCq549MpYC2D5zumfZnL3rkTT8ak7Rf009zmUw5fD6lkqOdSJC
	 YngfrMMvbtCSBVRMIXDZFu7pVDrk+Aq13c9hj3nYJdEHf4xQFczrlblouXgGmyKfzwilc
	 IGW0TDpuiAAlkxD8TEZC23n1hTDoFIlPpYpAYtjZTWGdeWai06BhKA+2k0/jby3i5VA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798051227;
	bh=iNXHeSLP8lfkmLLar/7FoVtuU/hQdWHLeQYsz38UOfA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Bgo7uBOmq6BF2+qO93p4GLN2eLmlIsWoaEFMW2BpXQDQb8l3589RCPazv6johCOJm
	 qSv5FzyxSrGW9NGiAeHib/J7gn4FJi9mxkjpvGX87YFZ06A4QzS4J7aYOlJIXLalV/
	 hJH9o9bsgq797aWgVnlIVuzn9UkLgx6C81igwN9c66v2/JwvzafiJV3zSsa4dFrHYL
	 +KHZwj1XHk7EerF2KOo9b/UiaR653+i0KKvLPWipC1ZXCiDmfI+UIIepMcFYtCz0X8
	 ANliOrMAaD3N/OKv6CNzHd22vO32e2iVv3rKu4F4pPMqmdMA+31ns3TPHmnhLWwdII
	 zB0jPIZxOBK0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6823B810C4;
	Wed, 23 Dec 2026 18:40:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E75972A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:40:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CDAEB60B05
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EOcOLHylN_sM for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:40:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CF02B60AE4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF02B60AE4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:40:24 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 9437F2003D0;
 Wed, 23 Dec 2026 19:40:19 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 19:40:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:40:19 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Marcus Hoffmann <bubu@bubu1.eu>
In-Reply-To: <20261223123105.616337-1-buildroot@bubu1.eu>
References: <20261223123105.616337-1-buildroot@bubu1.eu>
User-Agent: Webmail Free/1.6.22
Message-ID: <3ab89febec5fc1a7938cf9a4cfc82ca2@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/3] support/testing: add python-dateutil
 runtime test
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

On 23/12/2026 13:31, Marcus Hoffmann via buildroot wrote:
> Exercise dateutil's parser, relativedelta and using the system timezone 
> db.
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
