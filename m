Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82525606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 14:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Cntx/k8n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA07D6065C;
	Sun,  6 Dec 2026 14:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FByKVz4OnrRu; Sun,  6 Dec 2026 14:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3492B60626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796566126;
	b=CBtB3wcWAHI2YTo884JjiSd3vEXTzp983j9qj094UFUgiQq7YpkuXk8vVzgGtvnE1xoE
	 IRnrjBGggOXQjUhl9YPh9Z3Yh7rU84A86YyXXyRS3l3C45SOPqv2rP3qAjAc9sOMtJubM
	 BUwwK1wu5qKEdS58LiMyAXAaSr29vX6V4mrI7bIzVs1rYLOkgtnP9yJd8jBgwAODF7GWE
	 kINI76lhMj6SrplEnwU6XHCZFysIBq4EDEwYOPR1HnJ+Gbaam79CvIgblKm0PJBpn0kA8
	 W8R6saMapLicankCJ2v6wyB0PinQIJsrim+zk0qZtzYrivKGNpsUE6hYOMnH6TBkirw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796566126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=A8UWnBLKTtk32viVYCJ4M+O2x/4ig7EyHVpSW4sZees=;
	b=EYsRHcgFAuZmDSdcCmqNqh1NmrlXmTMZYfuxL72HPHXHKNbVab5d6nif1WHJnE/XEGhw
	 lJbzgrg8PkE+gel3rJdcgKjwswl+ePFhXJ2h4zc5xLd7DlBgdb4bOZvl8We3LiJgaQzup
	 Ul1fzOAQ4RAZYBiL1ew6T/l7GU8gvUZP0e2hbviPQgEWqErM0bHRBOAsB2WdJtDy7lEGV
	 i+CPiS0e74I8zPjsXQKu5KGo19Yko50/Nx3bwdGlixpwRRwpLLWry/rDI+dFE6vIjoSKO
	 Sq9WAVhiIZBGefxdrj6qeljj8iC4w8vvNTY9MfKqqEuXcSbIP4yVsuc02yz4hqjGK5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796566126;
	bh=A8UWnBLKTtk32viVYCJ4M+O2x/4ig7EyHVpSW4sZees=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Cntx/k8nQRGrawhIQT8166QNVH8SiJl4Q//Ecl3t1DvJED5JKOZM+PBkS8DsvR49b
	 15ZCPTPBzhZFmYbldvshtGMmCElhd8lj+x4WFPXYyNaPpB2L4lsul5ZRF+bfrJrIv4
	 +QdZVFRNbnW89UC1zt3crjuSZQa9Q96KaBmYYZeRRotIVs3/DWi92Kd/zEFfX+LTPb
	 Vq/xWWl5Q6u66MWFkWDBkLlSy3alDe1tKbJ/ZjLvDkAEtAZOrnXJdZVG4Tad7jTnz2
	 5NFeJDX7EZynW0AWnBL85AkEBLtfcFrkToXQYGcEy7KQqzFOZfidHpGg04GSkv29IC
	 s8g16/DuGxxxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3492B60626;
	Sun,  6 Dec 2026 14:08:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A6C876B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:08:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F08E7406BD
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:08:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xO-v8dw7LuM3 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 14:08:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FD46406BB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FD46406BB
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:08:42 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id B2BF22C8564F;
 Sun, 06 Dec 2026 15:08:39 +0100 (CET)
Message-ID: <608669dc-9e41-439c-9eb5-d9723950e723@bubu1.eu>
Date: Sun, 6 Dec 2026 15:08:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-6-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-6-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 6/9] package/rsync: fix static build with
 libidn2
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
> On static builds configure fails to link with libidn2 since its own
> dependencies, like libunistring, are not passed to the linker:
> 
> checking for library containing idn2_lookup_ul... no
> - Failed to find idn2_lookup_ul function in idn2 lib.
> 
> Retrieve the libraries to link with from pkg-config to fix the build
> failure.
> 
> Fixes:
> https://autobuild.buildroot.org/results/c6b/c6b69e8f286ddf68285ab51eb22e97f4bb05ae4b/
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
