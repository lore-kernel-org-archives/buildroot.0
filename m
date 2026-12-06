Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFE8606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XHj+jI3v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 400DC4068F;
	Sun,  6 Dec 2026 18:44:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JygVMW7K5a1N; Sun,  6 Dec 2026 18:44:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5603940682
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796582697;
	b=h6SJu2XEuxT49sSOH7pZzImsy7R950vvtlYa1BCcJswwSFZvlPPCwRLlyyMyamlTW4EC
	 LaklhcX/TIoDwQ/nbfCUIGJllo5RwHDwh9ziXugxG459ShLzG4QQ3vnI2li0RNqfEkl8w
	 MIkv69Jwyt8NSymvMI0avmOIhkpe4azJfwOHiDjG/fNLk0mbk8+TIQ6B6r6X72ZcpOrPT
	 MwpJq8LANtVNb1ODTs6wdaE6a09S4LYtpGIj+67tZCdFo9306tFdPe8IDaUNWdSvHnxoB
	 /xaApQ2BH+Um9t4ZDF6zrXE+O0P4oi99a4eb65mYH47jFQ684TfGNPobMAnEt+dwUsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796582697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ZQfWDee+xaHHwFt5g+Oj9s3FrgudwRBaLR3ITNt4JdE=;
	b=LF5EmsX093WFKaG+VfHl5aoVjPn7oNQZ7TeUoErUGUcVMkVZieI/hWbk0ECxiMbnpZiK
	 fq0oA7scyv26XjTQvAXh3/TNG7EuZwxGYLwxuFuqClVEqnP9w0jNw/ZTMbIr+FFDg+NVe
	 UaJcIsiRKkLWqrG/N0eHmPmFypaxEyybprP03kfWyDFUEaKwxX1WbtTDrtnt3RxXZ6aZr
	 NGcon0a2YKDF5Gt/skrss3OMuEMnd4mHnxib8NiJo42rvZsuKk5Mb5ttsJnPUMRxiyouz
	 eo0jHz5GyGykix148NeVS3HKGxj7p3qbucJrctKKihRANwQlhCEiwQPjSsQU0xuBOmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796582697;
	bh=ZQfWDee+xaHHwFt5g+Oj9s3FrgudwRBaLR3ITNt4JdE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XHj+jI3vTS64Cs88sd1lYwFFo4AIqCnlAd6fUw4xiKQTYIOUy+DFYjYdLcXnabWPu
	 5Zb3AuwNoI+Q8IIOsqNaf2lvB+W8TTgj9kbrtFazhpoz9xffydv4PkiisK7bv7UHpV
	 eYWKhvz5KDRC/h/7iSRq+DcjIjQ9K3meR9yawtlJ1HVkPdK8c1kqgJGZAvWok/jHaQ
	 RTw7NRCQXyJsSO+g61n2k+eMnZFz4ZjWe/nr0lyTDlSNfjng26JJAR9IEoorlRwy2I
	 Y+YxtqTa57ID7uxpCoHObLqzS7h7kQbtS21zbtFMp8yCa9NMkb3E+NmkvjcCZFWmDK
	 5W69sudHVsRFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5603940682;
	Sun,  6 Dec 2026 18:44:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C1EC5E0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:44:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A723E60613
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:44:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kw2kd888UThY for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:44:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B140B60607
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B140B60607
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:44:55 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 701092C85071;
 Sun, 06 Dec 2026 19:44:53 +0100 (CET)
Message-ID: <5d93da69-76df-43e5-86fe-85306910edb2@bubu1.eu>
Date: Sun, 6 Dec 2026 19:44:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-9-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-9-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 9/9] package/igd2-for-linux: fix build with
 64-bit time_t on 32-bit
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

On 12/5/26 19:02, Giulio Benetti wrote:
> expirationTime is declared as a long int and its address is passed to
> ctime(), which fails with GCC >= 14 on 32-bit architectures with a
> 64-bit time_t:
> 
> src/gatedevice.c:2640:265: error: passing argument 1 of 'ctime' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Add a local patch declaring expirationTime as a time_t, which also
> avoids truncating the timestamp, to fix the build failure.

I reworded this to clarify that this is a backport of an upstream merged 
patch. I also updated the Upstream: tag in the commit to point to the 
merged commit instead of the PR.

> 
> Fixes:
> https://autobuild.buildroot.org/results/6a9/6a99fc124d410f01c7f8b40ca53b15820ecf9a61/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
