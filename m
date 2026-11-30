Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D8A606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 07:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nz/YD5fS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=ZhqtfFvt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B77DB605DF;
	Mon, 30 Nov 2026 07:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 21Sa_2VzqF0W; Mon, 30 Nov 2026 07:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8082F605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796025030;
	b=q4EnRwTU+0DDYL9LSCec14ON+83JRdZAabLnduBXHrvBCuYrWOMTsF8Mo6bRpY2mqNGo
	 vDgL4JF5F5+SL/kvm29ONZFn0JLqJz6WIjzIDZ6a59mvnofxpIsbVEPALOr78SHk0qv2i
	 96fh+GRb6wKO7rdIYBEBAM2R2mfT/VwNeJf8nXU+i8S3ujquy5Kyx9Qf1zqYgOR8MzyWi
	 ZsT/L4WiOuWas1aT/8j4tCOXZaaPDFUe3Ks4tMz4BfEflfkLr7TDbd295dgpTKlzYKPM1
	 RNhsv7F56qdf9dcnZbqtZbZsUnddAGixk4m0MhaS+FH9FVvyJe6uXWMh17GUMdJNSRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796025030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=K2cqfQO0v4M0fkTRPnmX5w+FQbeOU6OzyJe6YdZjee4=;
	b=kv2iPeGuHJiUVLLd2baZ8rnGAip4mq/I2Mm/5Re00O2eBbQxN8gkkjBqmqgqPPqHSFaW
	 NoeqfCIDM85BpnS8U6E4T5MreGspgoT2iT214o5aoOMI4PtI5gD5vfiob8dXiAJlO4THf
	 kfGb+TpDQfXtvDOmcprXehzBHtOn8vQOyiGPIy5Fnwn0wSJ+57l1EX71dBSbYMK8qsvMZ
	 LK5mVUlVjgXRpb3BbMUn2+RjlgtsDGzbxrI7FEl73wg2DHnYxO+ZkAeBM5MLcPs6Uuvyf
	 /mWBTCyuxZdxKJ4efGR5hiP0LVHpbWVPbBNe2YbP038M5IyLvAMQXAWg1lQkQUJO20A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796025030;
	bh=K2cqfQO0v4M0fkTRPnmX5w+FQbeOU6OzyJe6YdZjee4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nz/YD5fSxw4oS87FR7JhuKUelROa+p8U+sMOnQ0Okxxvh8//9sF2A5UKc+jWnFE1u
	 S8kM/JUULy13aJ46uYBwVn9/jl5R0WU8yJG53nMg0X/LWXUFq1yZSlxsy7ouFQZv/S
	 eugY/vtAKRn0FyCf/W1BJ1AHK5L+k5qZU5oaH6GEZzELN1yiydB9o6LlS56TFplToZ
	 kyaPVxmQ0MDXgyOR69VaIPVXGoQiArFUNV+SOxs4S9L+YjYrhGjQyhGFTb+//XCgIf
	 K206elTcfzncN9hVh3j4nZPuj8xf682KQzgk9KqON/bOIFaf1rIoLziwPOj2tdlrcS
	 bYiikukZ4UujA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8082F605EF;
	Mon, 30 Nov 2026 07:50:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EBAB1472
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 07:50:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DDDC4400AA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 07:50:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ifyTfvsmQbJH for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 07:50:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B7C7540098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=ZhqtfFvt
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B7C7540098
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 07:50:25 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=ZhqtfFvtofIzu9lvppWJnIeJureS/4Iq82/B6H4qeEQTh2Va7XLbcCtckD2jk/Bj5NAe3KDMpjotfdj8fxiivwz84rEDAOqKzcmcFwoZdSyYUU6R36iN6ahnuuYhgNLRKF98V+i7UmQsMOO9wN+4uxh9FvPAoGL6VlmLqr52oCzzJ6hd7HktHGZtwS+FoGCF1DRM9rVA08ofJgCNrRBVJZAm+IMaIHh3WEbN/zEFu+smmrxdQaz3g5BNA1KIZk+iu7siVhTkHFJ2rrtsHHnCgOEdNe3/WASbnR0Tub6xlC1KT9qJi82XyQ6iAZCz10r7ydgkTuL2hpl3yKAFaeZ4HA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=oczMQEnZcANQmAvUoUC7Dt52+3rkplAQIERRusViQS0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -168666325; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 07:50:21 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXw9T-00000002YpS-2heF;
 Mon, 30 Nov 2026 08:50:19 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Joseph Kogut <joseph.kogut@gmail.com>,  Romain
 Naour <romain.naour@gmail.com>
In-Reply-To: <20261130062530.16656-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Mon, 30 Nov 2026 07:25:30 +0100")
References: <20261130062530.16656-1-bernd@kuhls.net>
Date: Mon, 30 Nov 2026 08:50:19 +0100
Message-ID: <87v75e4v2c.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.2.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Release notes of this bugfix release:
 > https://lists.freedesktop.org/archives/mesa-announce/2026-November/000877.html

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/3be3dbae39b4b360f19f304ac32286042789c00c

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
