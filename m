Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4120C606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eL+lKucY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 180C4405C2;
	Mon, 28 Dec 2026 16:47:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U3uv_5npq4F8; Mon, 28 Dec 2026 16:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 30751405C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798476428;
	b=QoGFkNPKUWyia+6lUskeEvKt00/3NSTdKr1uFN7C1vIk601NlEDKCI/qxEBEKG9enXRi
	 4CrvUM97yBNZcZ69KO2ycTwqWU1Et5cfjB/sMee4qsehRQpGeHmH7LIvdngo35Eg7mCVE
	 ksx+7Nv3No1lqkvfEGi8DhC6naxTlBzEC7bjzIYpxojzJKnGE06sSUeVHJS8ON+3armWv
	 KWIzSu4lgOzwsSBOZmIb15GdvkV4MVvlxZrJusLUPeIWG4qdPs061DvwDIdix+ToEbYtu
	 BTOZhqwxGl2R2Q1T1IuvMRn6cS2TQ9MeMvYV97HcJP8U7VovUeykylKZpDf4LzVrtbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798476428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VRwWSfb6exVKOuevukVldgzgyQios74LT8b5/YroslA=;
	b=p85QVXECIu2e+3B2oqla0/zpeC6+qciYvB6aVGuGu+nstXzqRd0APrIdON3fvOUQkpmL
	 P2Zm3Ya2GRBL7pr1V68lngXZTSNpuRlcjmu0EyRn6X+8CuGKp3qAuzlv1ZgPCKaYSPQlf
	 3O1nj/DCPU9vFIGt1IM/jYwYMsTqVXY1H51JlKf1RwpuLtqIgWBpbPHvotZ8yCi75AAEQ
	 kT8UhCqNV35aijRdl8XkrJzrx/ny7R+8TsZ7CllGnIL0vqFGXjqaRydkm0mPUlguW/GqE
	 9NlP3RqP/qQMlCpad5zc6aCj1+AEfufl4iB0iW30L7npWmJkPD+R7k81e45XiE8ds5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798476428;
	bh=VRwWSfb6exVKOuevukVldgzgyQios74LT8b5/YroslA=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=eL+lKucYzF8NI70Z7mSkUwUZbE2Ak51cT9Dror+p/OXfcz4eD/kwxvrAQ1qPjGcL8
	 HZDY6AzqwNWgRWMFK0TgFt31f32X6GpSmddm8QCrc4oAt4MIRXQE6RnxQJfnX3wF/e
	 dmU9+AhxghqFbvmbopW7eNrI3I4/8UnXz8ZPw9KIEz91IkQsNHwkBaMm56/zjbjwCA
	 lAUAKZIp3gH4gkdfNA0OvLPVcaYIn/sBjjA3OMF9fpwcq6/GOOl6g0yDi1veThzqup
	 jPkiSvokaPqMaZqb5sJIIfxqjikWcJlhUIV7+9akbsQNxnP73jH5KmGblb/e7/BOql
	 YWuhAPtuRK4MQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30751405C8;
	Mon, 28 Dec 2026 16:47:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 597B643
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3EF0B40135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXCN9J_WMycr for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:47:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7F683400F3
X-Greylist: delayed 486 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 28 Dec 2026 16:47:05 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.91;
 helo=sender5-pp-o91.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com
 [165.173.182.91])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F683400F3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:47:04 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 17984764205391005.8611993206194; 
 Mon, 28 Dec 2026 08:47:00 -0800 (PST)
Message-ID: <f3a79ebb-eda6-4932-b1f3-5aee3f057fce@zohomail.com>
Date: Tue, 29 Dec 2026 00:46:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: buildroot@buildroot.org
References: <20261228163833.137317-1-kingxukai@zohomail.com>
Content-Language: en-US
In-Reply-To: <20261228163833.137317-1-kingxukai@zohomail.com>
Feedback-ID: zu080112273c86b60a4837538d2de4c2590000294d475e986c1de18b5f88a2382eff0295fce394aa58221927:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External
Subject: Re: [Buildroot] [PATCH] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Xukai Wang via buildroot <buildroot@buildroot.org>
Reply-To: Xukai Wang <kingxukai@zohomail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Please ignore this patch. I accidentally included an unrelated
patch file in the commit.

I will send a corrected v2 shortly.

Sorry for the inconvenience.

-- 
Best regards,
Xukai

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
