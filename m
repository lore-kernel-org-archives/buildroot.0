Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC96606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VNd0gt8y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 165EF80B2E;
	Mon, 28 Dec 2026 09:41:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kEh-rYfHeYwM; Mon, 28 Dec 2026 09:41:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3FD9580B52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450869;
	b=W+2DHEMNZgDD+30cCBbsTiLhFlvhskuddIf1gruu0KAN8hARtCvMXvuX39+Ihqzej3TP
	 cg3HDwFslVhVk7kpDnYo8dznj3r5yaHubjmApZKggamxpVlhZQ/km7zDvRNV2SlVyM1No
	 8wqGnBa3K3SrusU+oLTv7VKuw1XuZmRqdnqPiw8lpHS3SoQYZDTZHsLsCG8t3kg3Hl6yO
	 wgGZTD9vO8zYoLZo+ePXzYvZ6quVC9Qn6dNW5zTf5xwW+aGbP1GgXSFNlBzwA/G/T330e
	 8z9WWljD5Ig+PTKa6+h6kO/6hvB1+zc+rv/RNNUhuO+jNYHUNE1UFlTTmJMlGnztLFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SWcUagxPb4ZO9H4mGjSoqAp+mMx0PArXxzl3Rgy9X2w=;
	b=lNRwulXSSMRztSNFtEuR/dqEG0TDqDOms/13IRs5qkue76Ivtwyk2PC33JAGcfncaJGM
	 fS6NJzZ0QgBg9NM+e32BNtnhKcImNOUgIc7nXxTBlo0csNoC/mQNLc0+nRDy7Th0P79RE
	 nQnY4pESKPr8ENoG4tZrphA92BEAw9nqp4lhjktlQNa0EL6pOOB7tISzTMelIA1T/TfUY
	 afsTCk4+6IKDeWsooFTpoT51/Zi+8HlWyTn5+RjBmI004PjGqnasQNmtxXsGY0rbqjXeO
	 1NkzMIOoOMdhtLAQEmKMP+E8Gfh8lsuJR1j7vKGOWgUMRFs00awMGQAFB15qQOvremA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450869;
	bh=SWcUagxPb4ZO9H4mGjSoqAp+mMx0PArXxzl3Rgy9X2w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VNd0gt8y2dZERNXRnNr4mIBUKC5YvMcVf3CEZeYIirPmbpoqOBdVdkTdbp+vmdCwZ
	 419+rXi8oyVHebngAJ5gsayI1pZyQJwwfipzhC1REU7Z16aWKrZka7q0PttBAKFmCz
	 cB4xxPNpfDQ8TMc83bvgEol1sczW0N1eBwIg5Mzen76wl1yljv+hxvJRB2CQh7qjic
	 E51elHsCqgp+fMOLBiE5rxsgcBq1a6UGy0ssbhIm08zCW/2KFlBD1fHWY3IvOcj2So
	 o/yGgW9nitbtkUEqbRnO+hGyV8TGVgd4p3GHl56vRriDG8TsP7SMy9HGty4RqzjaYj
	 S4Y0j2Paz8yXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FD9580B52;
	Mon, 28 Dec 2026 09:41:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F7312A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 754CE605EC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oyF8-f9CyfcL for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:41:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E483605E4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7E483605E4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 513A0C12D59
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7F33C60776;
 Mon, 28 Dec 2026 09:41:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C31F411550051; Mon, 28 Dec 2026 10:41:01 +0100 (CET)
Date: Mon, 28 Dec 2026 10:41:00 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jorik Devreese <jorik.devreese@barco.com>, 
 Thomas Devoogdt <thomas@devoogdt.com>
Message-ID: <azIuqAFN7rG8nnzU@windsurf>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
 <f7efa1f8a288db5ccadb320de695dcb8fbebb3dc.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f7efa1f8a288db5ccadb320de695dcb8fbebb3dc.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 5/9] package/sema-linux: fix build on
 32-bit architectures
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

On Wed, Dec 23, 2026 at 12:17:50PM +0100, Giulio Benetti wrote:
> The driver divides 64-bit values with the / operator, which needs a
> libgcc helper that the kernel doesn't provide:
> 
> ERROR: modpost: "__udivdi3" [driver/adl-bmc-vm.ko] undefined!
> 
> Add a patch to use div_u64() instead.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ea8/ea858b27ffec491c8798ab5768795595af77d983/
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
