Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201E460A3803
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P8NEqV0D;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=U+w9Wh4b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDF5740F4A;
	Wed, 16 Dec 2026 10:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLd6jGhBGZtv; Wed, 16 Dec 2026 10:05:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B913D40EA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797415506;
	b=EPWzxnfU9N+QB8MfcF6kU5XlmrJwjrjYetXEB5MCooRkfwrlPDGnvxb/4bFGgRi1zBuk
	 VJBMZ4ehHZaG96dU9kfVE7ENY46jxA4pwmzlv/SF+Ni9K0EwFlrI54sUCWsff4EuFTXfD
	 NFsMvoymHWpvmlkzNOwzyslMYLlsFP4fyNsEpSLJY9F9mAzSKaUly1syZKEDFRJYCRBhw
	 VZRmR+JUyPouDtracwAtgay9HqbYuAVKwr+L5fYZkC1xW8dZKX3OpbWPA70XMzbSlGwOt
	 DRMQOREQqbwXgE3WI7cS9lWwAJonRA6R+NjawtuvvPe8dPx4+/HSMMBbvu9H+5Y6trw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797415506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fBAYD3w/M8xHcngLCPdsxZoXgsOsyu6qqUU9seZivNU=;
	b=lgmJ9sU97mjNo/JzAKK/JoOGLuh1gI6xTMhGNHBn3L++qM5zWnGBvTfrPpObDV5rBpAl
	 T46fMbAfG7Er5oQSNAoqPQZUG7wq7Y6RbeCdnKvZw2fz7f2ekvE/uXfL4qZzlRYftbIP2
	 ML/lqJ4BOpTWz+iqZ2T3bldwKAWdPm7YNsL/HzhKo8KRipCqh+j4SQ4Lmbsx9QmE0jy7V
	 8TQe/hzroPw1HeUfNd1dsMowLFxpN4oLb2MIkYDTIfM8CIu3ZacBspgQuURdgSPIr0/ta
	 jLbRGsYyfbVyljDjQIcaKUWPFvgiYJEGKK+Yk5gRmtWdaWGulZCX9OtIa05ktSxb+Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797415506;
	bh=fBAYD3w/M8xHcngLCPdsxZoXgsOsyu6qqUU9seZivNU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P8NEqV0DJm3LPR9b/OQ1rSEWbYLuUWC37M8riHBjTkV5zsjULCw9OwqrdU+xNvO9q
	 ++MKPjUY0HlKqqV6j3sRfbsbd10GA64Xs4Y0RgxrLo9a4LwOVu2tAC0EjDnyg9tTSJ
	 sGAtILhkrGpCX0n5XSAxLKOxwYTex0AvJR+rIKQ6aGvLsG9B5kRc1d246jW5hu8NPy
	 k2F7N+1dLd4kG65kHac22A3PNxehNORWdoOnTTe3uaSmuykYeEMHgVdvgTZLxNg+++
	 fVqTWccZ2fkqseAYOxsz90ZVRpgzt4SH73E6uOGWFMc6lSz/vwqhX4DAe8iqw/exGI
	 5sdj6m31d1KIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B913D40EA1;
	Wed, 16 Dec 2026 10:05:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A9B3762
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:05:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 80FDD82103
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:05:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XG-CPL3V8WNc for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:05:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF3FA81201
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=U+w9Wh4b
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF3FA81201
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:05:02 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=U+w9Wh4bJLxLUKVysyzP+0xA9pJ702O6ahiE87mvHH4CUyq98EEuFEuAS+wy5xZfVgwEm1n8eqQ4pI+NoTSN/e4JIwinvq7rxncV5iwz0ZTWBRB5I6VRlXgYBIh3jwtjNM5WVtDl1m8k69VtQxo4XTvLOlzwuURFas/IfqhXGhPq/nc2Di33hnBefv8pj07za493AFamJ6wLid/DLkAoij7dKeYTtX5QKffW3nXWUXs9lruG0Lw3Q3nDBF/A2EIw0sIRWaJwJ6PVJ1jVZhHiaMUZL3XZoTRoFpxVtr6gr98setvJYXzoV7QIGZZlXQ/ozBZSWctDarrN7sP2awds4A==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=xf5oq3sabgeRWvPV4Mp8DrCkweYKvshRsfTY8OYAm3o=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1261245161; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:04:51 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdlsQ-00000008aXp-3mzf;
 Wed, 16 Dec 2026 11:04:50 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Andreas Ziegler <br025@umbiko.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261216035653.1619-1-br025@umbiko.net> (Andreas Ziegler's
 message of "Wed, 16 Dec 2026 04:56:51 +0100")
References: <20261216035653.1619-1-br025@umbiko.net>
Date: Wed, 16 Dec 2026 11:04:50 +0100
Message-ID: <87cxr1pmm5.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/mpd: update to version 0.25.2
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Andreas" == Andreas Ziegler <br025@umbiko.net> writes:

 > Contains a major version change plus two bugfix releases. With the major
 > version update, a few API changes were introduced:

 >   switch to C++23 standard -> required compiler version unchanged
 >   require Meson 1.2 -> available from 07/2023,
 > 	commit d06e610 ("package/meson: bump to version 1.2.0")

 >   changes in protocol -> this is backwards compatible
 >   mms[ht] streaming support (libmms) removed
 >   DSD1024 support added
 >   changes in configuration (max_command_list_size)
 >   changes in database -> requires rescan

 > Change log:
 >   https://raw.githubusercontent.com/MusicPlayerDaemon/MPD/v0.25.2/NEWS

 > Signed-off-by: Andreas Ziegler <br025@umbiko.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
