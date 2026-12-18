Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFE0606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZtYcgvaY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=QgMxEHEo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC2B840EE9;
	Fri, 18 Dec 2026 10:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xZOsCPJni8Kq; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F98340EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589375;
	b=f1XASzZbJVyBoElTSpmgJk3bBDgoWd0b0GUXlUQ+BcaMc/njCUgjv2fXEN9cv1l6pXJb
	 eGlK64vnBZ26kOJY3tHdTU5+e4g29AqN3dmbIeNuFBY9QqcpeD6HFRcuM28bjiXlh2PXR
	 SWoIsy2MupZBPu5atbibr3OW55PyFjiCtXn8ePSVQQIoWgW/2L4uteeAE71ZbQYJZiJjk
	 luMiQoZYRr96tCH5+ZNP8qdwX1m7XVME7SBDBOg6XqYRZxy+3C26R6hqvImQnBSQ2s6c3
	 3NQW7+QOmz8LiY+02oKEAnGB0HuSpk1odgOS+92HuKc2ErPsL2UYFo4sSrsAOULkBsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mcb1xRBVL3vriGV0ti453Mi3dzk4vO6gkmCoaGcJDkg=;
	b=gbI3pCUoSDn18AjaGUe3Uwe+1jauD10IE72vwygah/vbv/FX5eYaOVOzZZhveiIW4DgR
	 SRMWdHqUfLc8StNbXVOsiZrbC3SsM09xAv23LN/ybc2mgCgaNRgNy6RM9tGxV4SlDQ5+r
	 QYY5q1R+Ev6gD6PxdDkO+5FRWNzE1sn66qSV82FEvK07/j6v7SDVMgqY0d8J/RK25C04I
	 JXulYZq5Nxf2b6Pv0dRIXUiiZ/gi2GOyPYVl25bu0brSR7ZY0REtk+19TUJKyuY5398nY
	 Rj+0+k34gPM1jcR6XNA6MYNdXyNOpHELmLQeXHLrbgVH4szdHKGGMRVcm3hoiNdAuGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797589375;
	bh=Mcb1xRBVL3vriGV0ti453Mi3dzk4vO6gkmCoaGcJDkg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZtYcgvaYdfq/3mpQtk8KIsR2FW0wDkriFTdVoL3p7cLT8Y6G5/iS4sgaXgGlav+3s
	 lBkWMBK0cxijTTCgftT2G6Ex6aSGosMc0F84fjCNoTdAjU2jFvI4dbQQ7JFa77Hem+
	 Xwa6T3Oz8U0PxpuobiQi55gqYMjkAVFg7mmmIJhJGIZ8ibJB9+T9z12/RDRh6jCluq
	 5DXMeQUt7dt9NJNESpcYEc5boiK0SwfJzN28SxwW37th483ieNWvE1hKgzaF495GF3
	 A38V3O8mfRuaeN/gXscafWt3LfXWoVOYOT13BPjHR+s2/MpUSOFzpCivXva/quPc1b
	 gCp0hGzryLv4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F98340EE6;
	Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F2E3169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:22:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3FC7D6071C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:22:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q6BAgo-Wvno3 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:22:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDE26606FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=QgMxEHEo
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EDE26606FA
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:22:52 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QgMxEHEow7aTCpvG0LxqoF9lAdHIuvEfmbP9MTjfncZPd75XD2p3wVACVges4toWEqV7RaN9zOEGzfoJi3IWUw1G4mzGuFHfXVC6gVDzCjo7JwYPlxq+cupq7j+TvW07B8ZNgatZstcR9Z2RanYVejxUBASQSLycSnEVSemMtOTSr7jDWJ60WNoFpw7vvP5wpqOW/+WXDXT7PiJHrX5s7FYyeV3QdXjP/ub7uu3u8V6NlGwSAgUTdGOm6aQM8kf8zNwTVnlMbmTN0H21GAwvkwW3Fbys4VkjOkZ4L4aLDM2bfsdgUhdNCK4EXbZbRwg1fg1UabZ4in8PEyCIGmex6g==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=Wm7tx0hjOcZ2rQzn8rTBH1XWlxiPFXMOJj9iPSZ4phc=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1963278047; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 10:22:49 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xeV6t-00000009xSB-3qfO;
 Fri, 18 Dec 2026 11:22:47 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261217133442.1651412-1-yegorslists@googlemail.com> (Yegor
 Yefremov's message of "Thu, 17 Dec 2026 14:34:42 +0100")
References: <20261217133442.1651412-1-yegorslists@googlemail.com>
Date: Fri, 18 Dec 2026 11:22:47 +0100
Message-ID: <87bj6ihoqw.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/am335x-pru-package: bump to version
 cc477fe01cab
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

>>>>> "Yegor" == Yegor Yefremov <yegorslists@googlemail.com> writes:

 > This is the latest commit on the master branch. Besides several pasm
 > improvements (standard error message format, the -f option for
 > FreeBasic array output, macro fixes and better diagnostics, a man
 > page), it adds prussdrv_pru_wait_event_timeout() to the library and
 > includes the ppCleanup() fix for GCC 15, so drop our patch.

 > Assisted-by: Claude:claude-opus-5-5
 > Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
 > ---
 > This supersedes my earlier patch updating the Upstream tag of the pasm
 > patch, which this bump removes:
 > https://patchwork.buildroot.org/project/buildroot/patch/20261217132428.1593317-1-yegorslists@googlemail.com/

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
