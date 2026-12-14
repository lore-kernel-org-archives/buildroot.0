Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC0606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 19:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MMGHsBfo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=lAmyoH8V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6C1D4063E;
	Mon, 14 Dec 2026 19:12:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFSu00USNMkI; Mon, 14 Dec 2026 19:12:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D1FE405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797275538;
	b=k3vJmtDiwcJ0bbP3vbGnO5Icst1L87os8vrHAb7bAwjNFV2MImoZWpT/50ShTfoqthUR
	 Uky+jZ6ah0yw+O9ndiJ2py0Cz2Z0AYOD3p857i4zIymRo0JDQ06S7JKX/hHyV1dfCmUii
	 RZTiRkSbRBMJnUkwd4DoiIloBNHEYDYpjn0vFc5tjXKT053XotywNV+b8j2VM4pyJYFyv
	 K54XZF98nSDY8xTSQyuO1rxsrkw3BuSJrPeox/IvhdKWnGiEJLTGi+TeCWR2ZvHAaz2Zt
	 9x3P0yK23D+SIMLzHzTYqWSBAsiCCy7CfJTZ9DGszkXxzhKJ7ZmnAXOpdBJom4FGlPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797275538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jf2xnrjc7UwhZu/Qgp7JKRYjleJKUoXT/FsnrtYmpE0=;
	b=Ik9EXP5P38dv0DLO+Z+msu/tdr/uYakQiGCmUkxUlCU0ywZtetUZOwVls+LNyaBE9Lv0
	 X/id1K6xkWBxaRrHBWYYMY+/BZp2MrLSoMSxKdkrlrmvE3c95LsxKAtym3V1LERNKjXyU
	 cV3GsR1AVbuhPf/YpNXIWatioAIVU6JgO3fWPmDuFDgJunAU3Mv+UJx2CkK+l7YNEBWMO
	 0yGtyW6zfc8yzy5ctPSVRG3RGYP6YZwnoci1AfLq8PXaQJnIHpb+ykSxQG2FlgKtfJ5du
	 d6RZFCTRST24+tE6qS7jIQ/W3AuS3m2rLDjjd+lkQhblpHdTVeXXnhFjGCVywp5n8ZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797275538;
	bh=Jf2xnrjc7UwhZu/Qgp7JKRYjleJKUoXT/FsnrtYmpE0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MMGHsBfoW2hfHF03fchOXKmO383/TcBUZC1MJV6ydSWal21uIRWgXZQgGG9sjwyx1
	 Ufxk3CPzS39gv5lFNR56homDA9ohKXQJ0UNdWSFst1UhGE5zJsYNfZDShlvYbSgr9E
	 PPxaHtkJUU6oEe3kDnN4EhDCh5tydX1y4gW1fF5j+cLuvhuMLNILoR2jrgzlTm4yYF
	 wxmQ08U/fxsXQ2KkA5xpY7Bvnby/tp+TTfugZpjT1XW0JXZxIgFg3jKe2GkaTAbSL0
	 SuTOFOfVDKdpPcdizAT94Z9U2lQhra4Hl77i5sKqyVzmySxWuZabVXoAAmxERTmbRP
	 5Vhs0YIvBCIKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D1FE405F1;
	Mon, 14 Dec 2026 19:12:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E7431BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:12:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6B3DA4008E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:12:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ua57AzjOyXrO for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 19:12:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 91D8F40048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=lAmyoH8V
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 91D8F40048
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:12:15 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=lAmyoH8V2S+w8f2iIQI0ebydQgymjGoPKsusADP5yMvVIYEXaDa3cHexnovUc0FR9kz8zc/78izv9PE2Tw5Zyq9FGFNQ3g+U+YiRlf8axq787EN/kLosSz0+6p0eBKhRl7RUMTVv44irI5cOK6MRpTkARJUuzyVBiw0SaM5jfQ2yJICCB1FKwI4uf8+F6M1PH75PrJPb1yHtr6NjslwrCjuIkfCLhkSnUK8gbEuAben39qJwCHDU/aX6AhVfTSP65sdFT4n9iMqZeA9wFs3JRbQXmOEeTo4lBSg0QQ7/F/Adm+TT6kzRdBKARxnxWXiCA/jM8vR1ZwSLrl40Hi9j7w==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=9PFk8INoP8apo4Woly5iMQMoRuR+Cz0n7sfHI4OK2no=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1096502509; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 19:12:10 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdBSz-00000003pTS-0SRS;
 Mon, 14 Dec 2026 20:12:09 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261214185014.3703967-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Mon, 14 Dec 2026 19:50:14 +0100")
References: <20261214185014.3703967-1-bernd@kuhls.net>
Date: Mon, 14 Dec 2026 20:12:09 +0100
Message-ID: <87zeu7zng6.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x,
 6.18.x, 6.12.x, 6.6.x, 6.1.x series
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Update the latest kernel releases to:
 >  - 7.3.8 -> 7.3.9
 >  - 6.18.67 -> 6.18.68
 >  - 6.12.121 -> 6.12.122
 >  - 6.6.164 -> 6.6.165
 >  - 6.1.194 -> 6.1.195

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
