Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF13606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YuWgROJT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2B3380F7D;
	Sun,  6 Dec 2026 18:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IwRLNYW7TnvW; Sun,  6 Dec 2026 18:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB67280F66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796582616;
	b=i4+QC12TwjPt9JFcXJOprrFSvnL6jXZYyWVLJjjBbVvKmuKXsm+OXb/vszgtfltqNqY0
	 As657Wks6/pxJM2H7DJfnbN4UUTXkqWJ2kKz786qkyAocCQFWc6heY9gsxEhbSB/21U1B
	 9n8ugG+Qjwaui4J9InDHCYWITUEzHUq2oXMVUf7tRmqA0W8ktVU4WSQ/OixyHLyIBR7EW
	 pwidC7NyXiyJtt7OJPsdr5ai5Ik93b6lI6uPeIdz02HaVnGUzQ854ed1nHub2vYD1/Sq5
	 4JD1VDOn5sKziLezN4w29pOyw9u7Lw9e5x/diSh4dOrWn+UZ46JuXeaLrW6BtDouIJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796582616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qOWT+BVsL05D/2ywTwXp5chfv68Cey/ZGcl40u56zyA=;
	b=WkN4T5qA0CYRo0kLQwCTOqvEGg3s1tzLo5O8Xq7BKupmnnYIfrkDhd9pA9zTpGrQjJO2
	 /tc+5kw/S6NK+MdwqYfInekku+3GQIP64cfhMG6RiSbHAuRrkFp3UzmwIiO44fRMZrDyT
	 nfdB1/CJj26Jb2Ul5Xp2L85g+tWFvW0fwfQB1fYBapWo20RmwmQtlz8exzL21AZ8nGQ+7
	 RCLlPe3l2YsFFo5Mg7Te/P0ZAcM/ARfgHWPPZVpv4nrNsbby6HnSfowtJMkk5wdz2WfGW
	 x5wpQJ+OWmP/dF1KNpKABJVV5MTwodeRn7cUa9CPMwg8WkDq/3E0OFXheWdf+Sc0pHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796582615;
	bh=qOWT+BVsL05D/2ywTwXp5chfv68Cey/ZGcl40u56zyA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YuWgROJTtaOPNB4cj/vLJ2rK7eLzW1N48YmE6cg9T3E74aNaDgOlqbn7VYNrKAVb4
	 zY1H8lvsQSIzWLAxeoVLe/TiY6wtJyMy1i+rgGOhNppJN0CZXnSnHfwyTiHll4wDDQ
	 QmKU3SAs6NJOxRmkGuGkfmtiG7PaLi90/uF9m+DRcqEQaqioY6TEILO/nbUFmoalwI
	 oU0g8TNdZrNmhlqzNSkYJgxAmzFOjmF/Sk0eEBBhLsho+qBAswQy/7bPCkI6R/fJDE
	 HSrl2pmRDOcpywDgH3EfUUrgt9lz3uQyf/HnCx175NeZsg9PQfPiAENgfUl8dyysBl
	 UbQmuT1d9W1/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB67280F66;
	Sun,  6 Dec 2026 18:43:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D5E49E0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:43:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BC1C840116
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmTIVp81M0lb for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BBCD440079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BBCD440079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:43:32 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 6C1272C8506F;
 Sun, 06 Dec 2026 19:43:30 +0100 (CET)
Message-ID: <4e89b01c-e29a-4ba2-b6a7-25abfe286905@bubu1.eu>
Date: Sun, 6 Dec 2026 19:43:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-8-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-8-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 8/9] package/igd2-for-linux: needs dynamic
 library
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 19:02, Giulio Benetti wrote:
> igd2-for-linux bundles its own copy of threadutil, whose symbols clash
> with the ones of libupnp.a on static builds:
> 
> ThreadPool.c:(.text+0x1538): multiple definition of `TPAttrSetSchedPolicy'; src/threadutil/upnpd-ThreadPool.o:ThreadPool.c:(.text+0x1a70): first defined here
> 
> Disable the package on static builds.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4c4/4c44c46ee55d56fb9353ae3f3dbda5b7524f251a/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
I changed the commit title to:
package/igd2-for-linux: disable static builds to fix duplicate symbols

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
