Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552A5606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CLpWBz1W
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29A7D40712;
	Fri,  1 Jan 2027 11:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2CwMO6lQ4qwO; Fri,  1 Jan 2027 11:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CB72340904
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798804185;
	b=MloRr1HhSZk6aYJ5pHR3PLkpGGHehQyMbBQI2KQ0F/HI27baxrYOLu9QkEKb3NtcPRLA
	 UTLCZJIzmUrBCdFWo2OOwAm1H1cByx1WZv6NFR+qtlb7pJhl4cO03ppKA0QOt7dKOJGm3
	 nAXSZ3XIpqGfaEXnCxEoaUM7KYgWBSLB4fUZblWnOr6zRGgmIoPE8FnT2YdfgeKCWylw5
	 B/tnvkdzZ6PJWwqJUXIOkrZk1ZlkznVuyrlfa7evKwjvDNpPcUCqm2cXGXE26OpHbVkLk
	 I6lQ2yKequCjO8CTzbDPpE/zfZ7An6QO8BCOoMMw32jdcl3bnwjxx9rJjVFLxu4jYng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798804185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=R16t+lxMI+C+zcxtDy/oz8UU1Mve21b93XydIGg9sIs=;
	b=GBZa902a25Y4OTONX0Lrcu/3EPxElU/S5n/31qeb55apzJs8gr/WJh5cLaA706g2fVNf
	 Zd4nlYSQ4meU7Rupn8F2riC8klXLgDz8MY9LldnpBQC4NgyakIiQEcbz34K4ze9AARnru
	 awDrn7bj1B6zXsgAnT5DSN0N3lUNhAdF5YK8cKYr91sfxSEZemGkvH8gfAh64MJTaJrs4
	 ym40SEHkaZesRfOWvm9R1nN4LBEeGDegRpT/E/wCR9oKvRFs0DDPblKc51axUMBTzmMrI
	 v7DMzaszZcJDc7sDcCPAZsQZHDhUyTU4dLtrVJ7BW8jg4ykrlL4hJTSALqxm2Sq7ImQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798804185;
	bh=R16t+lxMI+C+zcxtDy/oz8UU1Mve21b93XydIGg9sIs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CLpWBz1WzVrKOb7RBNtFXsP/hcGKzp//R5OG4cdrA/Ay1EPeMkGUKUX6Qz3PatWGt
	 50blTRkVmpISHLEMa5Rd7zCdK2DB2lbHaG8kQYT18MTmxQSujiGKyGAHcRwPN4W/YH
	 6Ga6aAUhmXsY7y1BrkzxS7L2Qc1kTlus/eICDiqVOEN1U/esbCT6568bae6YltSZE8
	 tWEPyjt5xjCM/4TRP1t88bvWO6+m2b9JATPglah/aLwnA36ZcX8AM/QnboaePOxYX+
	 +cR05mv9wqf75UN0IJenyEUyk9T5LFHQai7CKiNUyPnruHXLnbBzMR7PHx4DCU02yU
	 csYu6sNXa5kzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB72340904;
	Fri,  1 Jan 2027 11:49:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6C33D9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1FB9980BB9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FNXYoU-D7jQ9 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D89580760
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D89580760
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:49:42 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 7BAB3B00535;
 Fri,  1 Jan 2027 12:49:39 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 12:49:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:49:39 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231130121.49176-1-thomas.petazzoni@bootlin.com>
References: <20261231130121.49176-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <e003ee0892963d36b85670dff2b5a482@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/mender-connect: propagate
 dependencies of mender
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 14:01, Thomas Petazzoni via buildroot wrote:
> When mender was updated to version 5.2.0, which is now written in C++
> instead of Go, the new dependencies of package/mender were not
> propagated to package/mender-connect, even though mender-connect
> selects mender.
> 
> This commit properly propagates those dependencies, which also to fix
> the following autobuilder failure:
> 
> Makefile:588: *** boost is in the dependency chain of mender that has 
> added it to its _DEPENDENCIES variable without selecting it or 
> depending on it from Config.in.  Stop.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/11ec9d85bb2458328367b836bd9e20e464ab3543/
> Fixes: 34c6f77f89aee44e4e324646c3700c79442e2f8c ("package/mender: bump 
> to version 5.2.0")
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
