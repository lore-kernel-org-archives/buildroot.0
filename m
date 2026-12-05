Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D2C606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 20:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s2YuUviH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=UjnBTBxK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5316640667;
	Sat,  5 Dec 2026 20:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhvfaH8GgdCf; Sat,  5 Dec 2026 20:07:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D86540684
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796501222;
	b=O0RAfDJir8yO68T2/HO/ZhBG2CM70kvdVRCPwh+x8GteCuv6sYCSo1f0Ykx2wrFOJ+OT
	 6C5WW64fMzBiJe3u+ogY7em1SoOi+Izt4zTNfc04U28F0aDNc2IBr1ej/W5N20lkymGNc
	 0rqiWXe8c5jWofjvkvfVmHMsAryDZtbW/qTbkfrWO6kU2tHn3QQBELEHJeSDZZz0bdJdo
	 cNyYlCWJiXHZZjS18t8UofCVmlLHZMNJzBBlD92jnDcznKtLQx/NNII89BXn0qziHuSOn
	 ob9XZMOU95QAdLtu/659FjO38lTjd1AI2853YFGZC8wZLTdkP5OQwq7pnCTpIkRTpPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796501222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=p+FiWJqSVjo8Vz9HpF6Rduc7tUorbeb3eP4CQQ6y0MY=;
	b=a4sNIpchSDE0jj7I0oISHJnDj7YJJe8yZWpO+SsEIDYW0Y0jZHRx7pD8hp7oXUpKp+bZ
	 uaVlqsE7MJQ2qKJxuXxrYy23+LyvOnm298KpJUAzcrd9zhRBLXd8nxQABCtkcPA0AK3iK
	 GdDZ3X+uXAUDUDVdMOa9jCVyHfxUfwsrrCuoLS+cq/8KdYYayo5M8puyk5yuF7eGIzSt2
	 +J7wXlYFpGqo5fsKTKmWciRBcZ9SEp/20Qfh+o9cEorprCqgVJhgd1DFufkuw9cvi4g9/
	 Eb4Ak2T+PTwq6I62tldTc269ciIUmibgEb920r/0jZLjcbSkIuhAkgy+qwz1QNe8unw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796501222;
	bh=p+FiWJqSVjo8Vz9HpF6Rduc7tUorbeb3eP4CQQ6y0MY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s2YuUviHEb+z4zJPdg1/wSO9y1o0puWikqDGFUrslPmofce75f4ZdmW1rj2Di/sVW
	 6B8v1HP7FE0PPBYAdca5noJEROGBBBcAghbm3nPQ80PASkzO46whtirOPgldYWko8b
	 b9+b2YPLcrrjek6uLO6eTcyPbYmyucXAqTvZhqxQ/ZRXKx1RavHbbX2jNQL7MyXgud
	 DrUiH2TMstbIAknFspzlkMyEEgDLEfuuQSkdHBY0kSjFsGoZRQ+ivesDizkffNAKcW
	 Fi5ig8Miemb3q+h0fDljR/0dwzkyRkl7ZMSvxSNwO4fswNJnVsIyYcdloOFSCb72Qs
	 a0tsc2W2clUQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D86540684;
	Sat,  5 Dec 2026 20:07:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AC442BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 20:07:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4830381118
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 20:07:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jj047u09Vkz4 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 20:06:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24E0E81102
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=UjnBTBxK
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 24E0E81102
 for <buildroot@busybox.net>; Sat,  5 Dec 2026 20:06:57 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=UjnBTBxKhTkv629KruC32YMUIeGWQN/cu5J+Q4DTDMIHXD1nfajNY8Gh54et8LN+QjWHvdsnrNZCbXfT/16zvZbK4fG/69zfpdXjrzBAv7Vj7x7YtW9iw0ZnEHdL4+wJfgaec3tBOw2XX2x2gkx+l3FqQSdLesHU6zQhaTQ4iOX+3O/ystcCzyhwYpKQiUFBIYY3poQ03fi9d/xRzmpGoFMdd+L8bkN9LVHNU2tP0ZqI1gF48KJkOvNtpdW2C6MhN02Zf09JN7iP818PVO3GLQTjJzZhpWFOCqZIqkpD8s6Mm9S8nwduRSZpS69j1qUSGKg2m9MY6rjWqAblIpC05g==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=67Mxsaf//3ilZcFeSk+/oKWADgd9ChaMvKUGjdMjOjk=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@busybox.net
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -576947428; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 20:06:54 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZw20-0000000CaJe-3mBF;
 Sat, 05 Dec 2026 21:06:52 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261205154606.177033-1-francois.perrad.86@gmail.com> (Francois
 Perrad's message of "Sat, 5 Dec 2026 16:46:05 +0100")
References: <20261205154606.177033-1-francois.perrad.86@gmail.com>
Date: Sat, 05 Dec 2026 21:06:52 +0100
Message-ID: <8733sb4hlv.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/prosody: bump to version 13.0.7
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Francois" == Francois Perrad <francois.perrad.86@gmail.com> writes:

Hi,

 > +++ b/package/prosody/prosody.mk
 > @@ -4,7 +4,7 @@
 >  #
 >  ################################################################################
 
 > -PROSODY_VERSION = 0.12.6
 > +PROSODY_VERSION = 13.0.7

Any specific reason to not go for the latest 13.0.8 release, which fixes
a number of security issues?

https://blog.prosody.im/prosody-13.0.8-released/

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
