Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44086606A6AA
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FbLveHem;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GEzITwx0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2122C6064E;
	Sat,  5 Dec 2026 10:09:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVgrHJilPwFk; Sat,  5 Dec 2026 10:09:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 414156060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465354;
	b=gAwKukuhMDFV+xbOCKxznVICfXTcW4tIPjrVF/MAxn9yJCOM+JY2EyTB7Y/UikeQDtJI
	 NlCyk6NHG6d1mBgWIrvQXp6tRbVqvf6BpeujhRp9byKNl5YdXtzVlAuuy+5wJjasEcShC
	 fRDoccjkxtrYFI+aT9O6AcM1K4YNADQJzv623RidecIPoq0Txj1yGaD4bzZYeKtwPkmOe
	 CY/bGwM2PxMe9LSJtv7XfMqzdaxkeEc9CnZMVuJOkc3o7YYqBIhkSBO/QsALT3P6lPYcA
	 Qr4rU4yXy+0rOb28j/AytvvKMxE4JpW/CudGVoaTIiGcZGzC2cVPo0fjozaorCevoUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6PCWonUXCpvUrQtf1P3D0X6fCbWCDPBWspIx7Vez0/8=;
	b=nonHVA/qG85I3eWdATZpH+vn1sdT1Lal2UjK36I7LzL/LqktRqlR1Qk3ZSWqNXVFd2A9
	 mlDfxt3tMjnJ6UMNeAxy3tgIJBOHpAwZ+GwTQu60OyTSHQGUS/c5K3tORhDW860s1r475
	 DuUpVxl/2vRcgS1yhmlq1rwL8RrMRC2ixSSrotL/8KISb2DqwE/B8rkIAN/38csQHH2e7
	 muIioqawXmnQUJpta2fI+MWq4PRMJKWZyKC9CLg4C5euQX0nWbx/zI9CJhvL8eNte/jpO
	 BvOFtWvsGKaemuAXo+3Ni3iZJ0UAVcKfcZYx1Wtby3GqV6A8nf2Jz1/Sfe86ABpwc5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796465354;
	bh=6PCWonUXCpvUrQtf1P3D0X6fCbWCDPBWspIx7Vez0/8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FbLveHemSh6YxzYcdRRa0s5l+s5A+R6+LPPnAiB3NokfEnsiBF4RqW1yc5wWQ/ds1
	 VGynUCAW8YgH6T+Llo+Elnz968eIlKCzUIsFVUDThCrWacYSq9+kOlQZFxaUz282hC
	 CbQiD5wxb1lEBSDmeP2Y21kZiJx3VoFtuHPShy2nkNDt/a++MomktBIBth/lXslqKn
	 vxhfKB0FqD8RWR7pVP/0Eib40zlQfCTVUrbWHvCLYJ8AYyrBjdpFF+9vFJ+UwXmujB
	 2DZ/A4DtYGl5o7jZa6sBtE9IiGQI5TgwPvd6kPa8OD4V4YybOuIi7xtu4+XmjQsbY9
	 fGHuFAyD04fkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 414156060C;
	Sat,  5 Dec 2026 10:09:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E17969BA
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:09:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C811B40A5A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:09:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IK89NXKiiUUZ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:09:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF3A2409F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=GEzITwx0
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DF3A2409F2
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:09:10 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=GEzITwx04nJVFOmGdGiHQK4QGHxaC2zFWmkYOgzegjZk75DzKnzAo/RhsMbFP2GSK8Vb3mPsr1PSIC8cKKeR8Gb2GNj1LLWWb8VQB1HGBxGWQJpLfoLYY0IGjxaOMGo9iYPI7W3Qa5/XkFnCeJx9Mp5WQKJKBmpi0v2MU+Q5vI4EafKqTEYRnnPwxd3aKhofuuv40k8oLMQ66yjXLysbCEeUsCsBHdkZSZTbrreA/PxpVL6N5Q2FJMJuApHfKjsN56/3d2UN/ByZKPtKvXxdIEyCmG6yeN6uEVfBduV5DxH13e2RIqpf3dmchlkVOgWs7s3pD3xUDjPja2s4GUwbpA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=4uC7YwWQTQzyskRlP8vI90E9NVNIdq/tesC21Ai5Jds=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1182287941; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 10:09:05 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmhU-0000000B8k1-0UHR;
 Sat, 05 Dec 2026 11:09:04 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261205092410.29131-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 10:24:10 +0100")
References: <20261205092410.29131-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 11:09:04 +0100
Message-ID: <8733scjayn.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/dav1d: bump version to 1.5.5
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://code.videolan.org/videolan/dav1d/-/blob/1.5.5/NEWS
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/77ec1a7f869ebfdb48d3373f16a6ebc931bc45d7

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
