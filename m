Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB717606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SRbRoEbY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3DD1B408B0;
	Tue,  1 Dec 2026 22:25:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wqgJ5DsXIj_V; Tue,  1 Dec 2026 22:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5F554054F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163919;
	b=J00YVNj9IJK/4jSvLfkXvqlcoUzhpsGxlMnjq7lkRuAzqrRMa/ZC7Rz855+SfGV3l76e
	 aOdYtJPwzGah/xRB1V+qppEsuxAwY+fIxb5Ct6V3034YNmmIpDW81UhLcOuRC1WY2lvgQ
	 IRdghiyB8/ol0Vi2Vt+zl0DQ7DTKtDsTYRNl9Ts7TEXEA9vMjYAqU76qZgEHJHWj3DD1I
	 pkhtAlDBAzyIqTvIbeA9X8hm+7w56ImiQm4FgpWFWsC5hUmx82RRoEx9AAO8kDl9ZZleQ
	 IhI9sfvMXUavUkwR2du/eTOAMkMf8V52B0HKmbvPn86rQzbzYhXdXUprMUgRtX/cVcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8boTkDwgtHJJhaMgAhDEuKkfXXQcwtOIGlexr6/LAeA=;
	b=HDdoMJwKhypdnEo3qbFuy6kLnG6G+9X+1Z3IXq1qDoj975DEDVtnc1t2zA+wKWyCBNPD
	 dLsfQr83QNraoiQPLHJgh/INrSy3ScPMqd1hX0LMhPRS+eBCkQ7VMOznix72PgXiqcfSW
	 JMrajQp4A/6kVDupvhplM1yWZ4KX+VeYioU3aXe5aOPPjomfRnsC7hxBA34FSqVm308LQ
	 mnbj7UNCMF5637aU/thiDggaRccrnZicmlZsSgbDaew2yQkGQflHKz6rTl755OgCt5Qr/
	 tETcndYBDrq+4LStOMZac/qOul+e3BT8zqEuSgv+i4+19Y/UULhF8+q5gxa9QaFQxnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796163919;
	bh=8boTkDwgtHJJhaMgAhDEuKkfXXQcwtOIGlexr6/LAeA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SRbRoEbYPh4/xEqHl8yiwN4EXyo0vRUe1/g7/CWRyw2UuNyVkmPWn6IlzvSMsNUsS
	 NAdJ76TetyU7WrM9e/yWGb4a8wv7pXEs4/zQN6GKF6gkwdUQA4bzLo3RWC6rEgfZhh
	 txPfHvWb8R6GU9rLYFZ57LIizgnu0azRmLabqwsmbydElRXNbyGe0Q+3q9gGiPIAeR
	 7ZSaC/+H38AGPQMI0hmJDVRvnLXSrYsP8TBf9vYvNnoKn5rHZ1+zLphIXD4hEHzNSq
	 0/NC68Tvf6ZJLMcW/9CqFfQR0h9qc/qQPXFt9yXktJ+qT9ofo1kG4vSrAb1x+NFLns
	 RYb1rEzfbAtIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5F554054F;
	Tue,  1 Dec 2026 22:25:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DF212E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 63CE64018D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P1tS4CCcmJVh for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 186DD4008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 186DD4008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:16 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id B5A8D20039F;
 Tue,  1 Dec 2026 23:25:12 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:25:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:25:12 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Arnout Vandecappelle <arnout@rnout.be>
In-Reply-To: <20261201002025.1461003-3-james.hilliard1@gmail.com>
References: <20261201002025.1461003-3-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4f20b50f09185dc67bb4f09ba7684d15@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-bottle: security bump to
 version 0.13.5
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 01:19, James Hilliard wrote:
> Restrict the character encodings used when decoding untrusted input.
> 
> https://github.com/bottlepy/bottle/releases/tag/0.13.5
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
