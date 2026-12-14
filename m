Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DCB606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 16:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VqA/EHjO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=c7duGowG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B29E80D3E;
	Mon, 14 Dec 2026 16:02:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RwN5JDti0Kcx; Mon, 14 Dec 2026 16:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D58F680D44
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264153;
	b=i01LPjxaxY3quhr3ssBw7tddIKy0HIOQGQOXVKSbaZZ8vYfJksOcqRhD/zot2tHgTKkB
	 H59SAin9G23ujJpVWklG9ud6aR00ZFEXlxGyRXtod/3jSezJOQCN87qoCGjWIIMQHh5h6
	 u6CWrIVjaP6Da0DbC0FXbySuep2QUUBL05Gzvw1N2bYQEmjqfnKYa8UZpLiqy5qfM8/Cr
	 +tQgtPRKBoYOYGVaVuv13nOWBwaSZNev5QLi2TnbRCxQCtTles4JMB9WXUrQ6zaAFLniU
	 i7HHCIG6dytLMW5j1r9H9EGJfB6alOBj21rfsi17feRtsv4LBdloCG0Ne0c+uHq6GJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kYmEAJSmf5XPO0o9HL1lFuwAjsjGihqX+FAxFydqgcU=;
	b=T5Yx4lj4kgCS77xmxZkZ6YPDs2nrk2yXs6OChCmE3FNas95Dkfe4jzewMAP72OADqhdD
	 v2Tk/qZm//s8WXSL4Ojj8VOPaCY+IMXpBe585eWSIqZQUyOIQ/ZGj3Zap44iytEdxluSl
	 GMQosXXs1UTwsZ8Q+WfgaptFaLWFzTwpKq+2XJdA+PIj0uOgU1003TYSWiyEo6vr7b1Rm
	 TOl9c5zNQVjUBBL99BFzF5gwaK0nzesyUh2WDajiA7KJpKzbPN6umTpauFERs9wj3svWL
	 NYQoKTdco3jWzyH2JLn19cNd3ha/+gfAoffpU/WUvuZWvcYdKJWCSp76kv3D5KKFgEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797264153;
	bh=kYmEAJSmf5XPO0o9HL1lFuwAjsjGihqX+FAxFydqgcU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VqA/EHjOo7hSkj0DBPtAKBIxpUN1gTPCoNwbz+7xBlxwe/08mposK4xyHOxi/5Ka9
	 hXqPvWKJFX9HR+PACT6MXmyv4+PlmiB02TXcuywcbVhAzmm5rJ4KOdc78CIv7mjZPb
	 qHiAOQWQVFh7qkLyibn9SyvCGtxInR3KdfsDdZWQhWVvCuQhuzmSu0xdyAl3xEzT04
	 XTzMeDjBzBqtY3ZCJDnNjPzbzDNQTIperuIK12TDTOFjmrffWqozKHarJJmoRFbpIu
	 Rl3TYmtBbLpgwohJTCCrPpbWbBEW4muHsTdJy4mbxUWaPyvgyMp0lTEBA1wXJOXWhm
	 RSGt5NDnEnyMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D58F680D44;
	Mon, 14 Dec 2026 16:02:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91E2292E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:02:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8F259406DD
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psJcWjyoNrkD for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 16:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 80818406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=c7duGowG
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 80818406D8
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:02:30 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=c7duGowGtoqPC9VQ4/jahtRJ7EEU9n0LlaTHsD0lRcVPzbqqYOn5NP7IXwjChYTUVwDKvtqgaLDMQJkgUbKMsXuknizp82M0SBmBLeluDtr2FDlq68NrqeFsQAEvRMvnAhDKQpBVdXbirPcbaH1x6/sGJ0Zbehn6mllmL9RMjMCeZOwUkRWgh1XeznoOuTsGsOeZr7qXUEaznp6QOrQaiDMfiCaYwd877PrH9vgH/AhewtEqRjntYN3ST8vmCr6YnLEY21aRAw5bp+3f93ooLPZbF/fFZ+UMuK8oVgLad6Zm+y20QFqqzBnvKPgiOxIr/QCBLtY4PQDnT+Qi0csekA==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=J//F6V+kgofkRg4GrsA9iHEimYbSfvYMYYdzgV4mX9o=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1276633681; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 16:02:27 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xd8VO-00000001x3j-0KuY;
 Mon, 14 Dec 2026 17:02:26 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261214104422.400236-1-shirokovalexs@gmail.com> (Alexander
 Shirokov's message of "Mon, 14 Dec 2026 11:44:07 +0100")
References: <20261214104422.400236-1-shirokovalexs@gmail.com>
Date: Mon, 14 Dec 2026 17:02:26 +0100
Message-ID: <87ik0v6eb1.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/broot: bump to version 1.63.0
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Alexander" == Alexander Shirokov <shirokovalexs@gmail.com> writes:

 > Changelog: https://github.com/Canop/broot/blob/v1.63.0/CHANGELOG.md
 > Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
