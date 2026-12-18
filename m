Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF50606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sVEG+OAl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F84F40FBE;
	Fri, 18 Dec 2026 17:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYfrGAF6dZVd; Fri, 18 Dec 2026 17:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A18B41048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613838;
	b=rdRhtBuF/OEVBYWooG4HA6Mnk4uYSQEQZMegbQbYO4tygx7KBEg8R5vvA/Qyla4rHH2h
	 jzMGVRZc2O2aNcKCiUel9Kg+yhkaIlvhawq4okRMy9OHvO+4jKVHBqIBpziKY4Gk24Egp
	 6fSRykvlCCN7/HuWwi9Ed4XzQytahSDZXeXV2mN2GHDFcC2GuWL+tucQI/2vW7UfSlim0
	 rJD8uMPIPqPabTDJ84Aj64yLJXQlAreSmD2MSKezD20qwPWKRwMv5Y8PI1jVpXwf9mJ6T
	 tZDyEQVapkLutVLB0fk0A0gr2/RavKHDUQocmWtjGpUdEwb8XYINXTGy6tuC0CAaldg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GwgfH/V78EWk6fVbltOahJZd5NF3Zt8ixqzFlJH6LOU=;
	b=rCT6Eo9nGkVHjz3/3WRkJfEE03lT5gsexYq7aH1ZVsTovvWA1QmOuDQr4fyaC20lPsvP
	 CD/FZtX5fXvq7nt4Q/aCUsTceq0e7lqHanYIPAv9G8SbbqxxqXexe8db2Fb05L6TLv3pC
	 j/VZcEjHsBywB2WvNpkzdh4piwPsM6YMzMRbM58jSurErCUKVi7lZTWSHrdu4F2n3KkbW
	 c9ZgdSHpP6wuF1RsYszARev7vz0tl+4xH2MqtgjV3yX4oMxq9KFKqhbDPDVM+3MSLlrKX
	 T9aL8I0B4JhBOA6l/WJ5uAXEyd+3+B8rdlbddgZ7mKSe5yihZPuWnKSjt4lWIzXeCFQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797613838;
	bh=GwgfH/V78EWk6fVbltOahJZd5NF3Zt8ixqzFlJH6LOU=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=sVEG+OAl37SKtnexBACw0UmBaj+vGIshFmofguuuMM0AjSUpMFTE0Wrwgmg9M+ger
	 UFyfwQjZMy1u7LoQx5P5PrMMkz6FwobXSY8vIBlspHS9wVHqepxMkeLEFDXw4DaCdk
	 4fH6Jz0+V+VdoE2oX6Rlk7KG9DOhMz9bqqvZ2pve+6m+IyHGOg3gWI9MfVJ1af7kRO
	 R3xwdkXDhNL5kn/617UTc9RmtsoDrm4TwKD5tUK29CAsqQSXw8CglNHWkZxyvcX5CD
	 udt9wRt5ic2CxRYbH+F7EdRpE7AajdBb8Pecm9rldpKKdGWERfSCMSJQU7q8Th6H7n
	 XSv3jzJWQHtoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A18B41048;
	Fri, 18 Dec 2026 17:10:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 673FD25C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4CFDC41048
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WYJdR5eY1y_S for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76CBB40FBE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 76CBB40FBE
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:33 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 0B2532C855F7;
 Fri, 18 Dec 2026 18:10:32 +0100 (CET)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Date: Fri, 18 Dec 2026 18:10:18 +0100
Message-ID: <20261218171020.110189-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260206095423.3550198-1-buildroot@heine.tech>
References: <20260206095423.3550198-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/resiprocate: drop dependency on
 Boost.System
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/06/26 10:54, Michael Nosthoff wrote:
> when switching to the CMake build in 79adde0180e834f839c770caa14d5253544d9719
> it was missed that the requirement for the Boost.System Library
> was silently dropped.
>
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
