Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42213606A697
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XfHf9Bwj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 032F8506E0;
	Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSYXrhcs3vx9; Wed,  2 Dec 2026 21:32:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24EAC506F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796247127;
	b=q0MP9x+4ZFZ3L1Gb7os2F18odWI1u+H6OkVDQLDxMadGEm2qWaZi7vgqVYeXxdWRoMaB
	 MHq+OTGhGpHBFV/ske2WLqA5pBy2BE7+T3j0QF2eTjZWV0qOA4HFRj5o/pW0fAK7xcl/t
	 uMuYTh2+rg+d//k+mmYE+4+a7t2yiC2bPUaBQMtSjBkXUXFYkUupUVeJ+feXjf4UksHP3
	 3KkHEhfnM6aIAAfkMNzxUbFDzkK1hdo+0pbINgE4fCgunnN9DbdeWI9cRO89yHeUID9pg
	 BF8iuri0ah7e2wLpVKIn9RgZ8uhrP1I6dH7JCSJEaa3JuEMJ5EFMQ0zyCN/aC3VcTjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796247127;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Tf9L2mneDjIjwTYXwbkzt8kPhdEes5hbn0MheD7vLm4=;
	b=k43nleMTWyHrFXjTyNEt35bKu3xU//wMohy6MqFRd1rAXoH8bH5je117TeqWyeGyYuL9
	 Z2cTD2dX+dAiOWJvbP91Ltgn6RuAqB6gFLRH4IEDcAwgxkfxsKrj6QXw4wbAv7ZYjG1FZ
	 OR3/n1H2mgsu8/Tdib+VnjEQdU53vsnqUoff0TcDlO1FfkNgD8S4CODXLpmp2B1DX3C7K
	 v/SNhHyUwUNHIwBTBRd4vDZC65POGpVio4eKZtuuBO7scnGzKuWBxaRIFipN8ub5uwkF6
	 d9ZwU1LTfF40Y7G9NsUM79S1VLxU+FWgqSAWv47eHjcvRtcOtFIhYzMjI7H3Ae9RDyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796247127;
	bh=Tf9L2mneDjIjwTYXwbkzt8kPhdEes5hbn0MheD7vLm4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XfHf9BwjLhCn0ObcwTW2JLQopZ/tl4IAEhrRIHpVvn34lbPOWjw9SdtGKdG5tQh/t
	 mA1lPK+E+Qjw4WG1t3eaj4YwFQ9OZcARYTl0zy3fGnmIsfOa0uo/dfgtKnqFGlUSIj
	 mR06FJNgvP7GQgULPLFogKhup4Mnr/zD+F5h0ZvJKh20UAazdLGv2M5HspTaVBlHk1
	 Typk8NWXNBg3hgVLhjFupS4mGup4TqPQYPWXi56KwSriUVzg1UrrJWLSAA1VQBecYx
	 Xqtv8pEPSl0pvG/yhWIRoabXMSMOjiQqtmlRFJ0vTZJfc1OgFIBuhVihjbIexVR7RT
	 PiLjL1zxwaxTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24EAC506F8;
	Wed,  2 Dec 2026 21:32:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6564A2B0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 21:32:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4AF4E506F8
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 21:32:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MIaXh8egJkLy for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 21:32:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05DCC506E0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05DCC506E0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 21:32:04 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id DC9DA2C81D4F;
 Wed, 02 Dec 2026 22:31:58 +0100 (CET)
Message-ID: <5652347c-3a37-49df-8c11-cd6b57e6520e@bubu1.eu>
Date: Wed, 2 Dec 2026 22:31:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261201180917.4109727-1-fiona.klute@gmx.de>
 <c3d2a319-f3a3-448f-a598-d656b0093eb1@bubu1.eu>
 <1d536857-81b4-4fdf-b440-c3800c7c9866@gmx.de>
Content-Language: en-US
In-Reply-To: <1d536857-81b4-4fdf-b440-c3800c7c9866@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/python-tpm2-pytss: remove
 obsolete dependency on python-asn1crypto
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 19:41, Fiona Klute wrote:
[...]
>>
>> We could definitely drop the pyyaml select, we could (I think) also 
>> drop the packaging select without harm. Getting rid of the build time 
>> cryptography dependency would require patching setup.cfg or passing -- 
>> skip-dependency-check to the build though.
> Good point, I just sent a patch to remove the pyyaml dependency.
> 
> "packaging" is declared in setup.cfg, I think removing it would require 
> skipping the dependency check as well or an upstream fix, so I've left 
> it alone for now.

The explicit build time packaging dependency is already missing on our 
side. It works at the moment because packaging is pulled in as a 
dependency by setuptools or 'build' or something. That's arguably wrong 
right now, but unlikely to break.

For the runtime part (where we do explicitly specify it right now) I'm 
about 95% sure that this is not enforced by anything[1], so if the 
package doesn't import packaging, then it doesn't matter that it's not 
installed even though it's listed as a requirement in .dist-info metadata.

Do you maybe want to submit a test for python-tpm2-pytss, that we could 
easily verify this? :)

> 
> Best regards,
> Fiona

[1] When distros used old setuptools via setup.py install as install 
tooling for python packages, that was actually enforced at runtime in 
the generated wrapper scripts. It was really annoying. python -m 
installer generated wrappers never did that. So this problem went away.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
