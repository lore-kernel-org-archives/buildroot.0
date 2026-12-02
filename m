Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22742606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 16:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GtbdU9YE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEA4D8109E;
	Wed,  2 Dec 2026 16:07:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1bOT-98B8M4X; Wed,  2 Dec 2026 16:07:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3EFC5810A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227633;
	b=c62dBglScRIpJlikSn1se/RCruQX33827MRuPzZwbdRkRAFAV6zPBejTLTL1UXlHZqyt
	 qfEIcA4orYlzjl+uNdhHxsOhOX8jFs8xQ6m/VOGzzqcNEjJTWbVTQBGRhgdaNc9IYYBPX
	 zcwZTrEfjtx9vJzRMoZFO8QF4laV3GDQ5HWqm/YK8999senUxZcsbPs+gO589riOPO4G7
	 pcJSoj0PvEraqFN/gz1IUwNSRI13fFa1mYE1Xq4LsKA1qdpxy0juXTxJ088X5poGXCEA/
	 k7m7nI6zhgVToZho9CDop6pCRgML1jfOxJfQSuY8uatWzsUTgHk1/86q51cMS9p/EiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227633;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=u70nbC2coby3MZlA/CUf5aeLyn3eu3mx4NpRNAE5jAI=;
	b=CHfvAXznm3mCQ7OnFFZQJnjX3/I1LnF+315y2s+yHuZcnVn8h+NbvhJ72KDK+segaF02
	 PVr8EdiAsQpWUoi0GICdP6lyTDoyB8cNpBiYMkvYKJostgCD+jSUyV+igo+RdHj9lZvim
	 cgsm2L9ODjJzroGGPKJtMI0DKxbNeiR3z6kJsvCMmUBS8gJh9VY86p05ZfNE/kFjYMqGb
	 EvGOLLKSDHVQFj0clWGqeXYmuCl13+4hknoEnirtTRETwwDIQfHnIPJeiadsTN5CXlTvo
	 JweT2CvBPBWdBjIK94HkKKpOtLOEYd4RjbRcdos8d6mVkI0Te+8T5oVdKaVZ057xUHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796227633;
	bh=u70nbC2coby3MZlA/CUf5aeLyn3eu3mx4NpRNAE5jAI=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=GtbdU9YEarrXDRnYkCibCYf2ZlXzIitY7C+qMKsP4+GD+5IQSaS4DkgzeKT9RCruY
	 2XAqZ9TjYYpJfHYT/URlmHFkljyfK4GAPWjPmeTNQxIKOCZvNbhKNeKPsRiApXPOoa
	 Rvqgm3UTdAil/J0X89JUkyJvN0TZwFa3fWzif8zMte0B5nWqWuTS872wKtUpjrGEyA
	 cGCbSdnYEMOqXHeBvVRKnfzU3XSmEBqs+9Zs7fE248WYMvsazwxSMewjh1byxAe4GP
	 LKNH7gnF1HnxfjPsb0FN3ZMADAq3yhfJmen/GjEFgFKGUmTvwl1Njp9ZDRy8G4XNEH
	 2H3IwHsWgERRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EFC5810A0;
	Wed,  2 Dec 2026 16:07:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 474882E4
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:07:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3927F810AA
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:07:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iPU-uwVy9IKE for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 16:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 581A68109E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 581A68109E
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:07:10 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D980D2C85079;
 Wed, 02 Dec 2026 17:07:08 +0100 (CET)
Message-ID: <f8c85974-a8b9-420e-ae19-0816e4009cba@bubu1.eu>
Date: Wed, 2 Dec 2026 17:07:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201020116.1873731-12-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201020116.1873731-12-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-certifi: bump to version
 2026.11.20
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 02:59, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to master, thanks!

I went on a sidequest here and spent a not insignificant amount of time 
trying to figure out where the certificate bundle changes in certifi's 
bundle actually originate from in every release. I have found the 
related mozilla NSS bugzilla entries at the root of these specific 
changes this time. But I haven't really found a sensible systematic way 
to do that. Meh. :-/ (I've added this to the commit message here now though)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
