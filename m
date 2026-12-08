Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66DD606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 03:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nz3Kh2gN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B015940683;
	Tue,  8 Dec 2026 03:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rTVytnBw2aYl; Tue,  8 Dec 2026 03:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B25BE40596
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796699254;
	b=MEBSfFrVm3CP8YpDgA9P8yg35LhqF/i+YH0bCjfaDpWJUJ2m7Dk+zmLE+jlu+bGQfPfg
	 7a369973fM7H7isVPs5q8wFAHQQ7wp7p+uZvAbbgBas2F//T8KNJFmQBg2ohkaANs1YDm
	 L5dfbMvxc6cGyQIsZ3c0ZH1wV0s8DO6jPKo8hIPdKCNtIRxA3fk+bRY3BrSEoLMcyKwEe
	 Nk8bREjyZQvM+LKOoH1fw/eIhh9Xbx25rAwPhs33YDwf6M/AyUrU66wBVHmY0WcjFHLrT
	 5BNFxhTaFbiK0AT+ypR1FMVT6Gb/DDHWCuNF07BUbjzW/+RauUd0S+geT7cUdh95uGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796699254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=EguAsaiu13mOED3khgmnnHSIKfCFC5Hd5P2IrIiJcuI=;
	b=LCjhus6YHcgF/kZb2ru1YD3QnVPQDLiu8qzZT0EH3D5JUh3jnsy+xjUoWNIXmPp0w3o0
	 Yx7Au4LzkWOhtDu2E3YT4lqirwG7DK4+YOu/CcO3WRoh5b/wTdaFRbrIRII5n0YOqsoPq
	 rTDAKPwahDMQWGn0bsjCchYLpBUwMCF4iNB5nqTZdZkQy5n+DZUiPaGWyhk128DqQiE6f
	 WnDUhBrK17+GBJoIsdHYttLn1HbqMnpzuX2O0sSPL/wd/GYnviL9pHDgGjnygWqSrCYFX
	 Qpqv1KXU1hpdn4hZHpI1HVlXk8Sc3Ll9ezQyb0nYZnCxpUZe8sFqwpVWOGWncZcQBFQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796699254;
	bh=EguAsaiu13mOED3khgmnnHSIKfCFC5Hd5P2IrIiJcuI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nz3Kh2gNpqSs0sv50t66yFUTcElVpCcyjPVWFqMQCRPtVL8GK+MOblteqiUGXbVXO
	 I3nwk8nB1fa8QivNXyGG81qSg4aiRbLCvhITUKs0hV5krmJbG6M0BNrEZ0izQ5FrqF
	 +R7qTdZ4F0hpAsqeKq5L5Q4f2W07q+DMiTm4AAXEKOJorpBV7t4y/dfW66EmktSMQ/
	 F6/vVMf1U7NRjpOHScFPMuwkyvw90JOMFxxnHe1UdQHM5H3w01UQpt/2Mueaa0FtOL
	 FTAg/1Ku7YKkKceJqrPF1XQDDQyz5IC1rfsQNblI4hsfLeLk7MV3MAkPq6TuK7tphn
	 L1iJx7t+piHmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B25BE40596;
	Tue,  8 Dec 2026 03:07:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F261109A
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 03:07:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7539D400AF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 03:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aSUvrkPV9g-W for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 03:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4CB474007E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4CB474007E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 03:07:31 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CDEF02C81E35;
 Tue, 08 Dec 2026 04:07:28 +0100 (CET)
Message-ID: <4dd1173c-9f9f-4285-b3c2-bff2d147a140@bubu1.eu>
Date: Tue, 8 Dec 2026 04:07:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: yann.morin@orange.com, buildroot@buildroot.org
Cc: Vincent Fazio <vfazio@xes-inc.com>
References: <cover.1789706718.git.yann.morin@orange.com>
 <71588ea1ac7d7cc7f5f5f30fcb9c02e84ec12ccd.1789706718.git.yann.morin@orange.com>
Content-Language: en-US
In-Reply-To: <71588ea1ac7d7cc7f5f5f30fcb9c02e84ec12ccd.1789706718.git.yann.morin@orange.com>
Subject: Re: [Buildroot] [PATCH 2/2 v2] support/scripts/size-stats: properly
 assign pre-compiled .pyc files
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann, (I was looking for something else and stumbled over this in the 
endless backlog of patches and it sounded interesting to look at :))

On 9/18/26 06:45, yann.morin@orange.com wrote:
> From: "Yann E. MORIN" <yann.morin@orange.com>
> 
> Since commit 3fed42456693 (package/python3: use the provided pyc
> compiler), we abide by the PEP 3147 guidelines on where the pyc files
> are located. In practice, this means that:
> 
> 1. BR2_PACKAGE_PYTHON3_PY_ONLY: there is no precompiled file; this was
>     still working so far;
> 
> 2. BR2_PACKAGE_PYTHON3_PYC_ONLY: there is only the .pyc file in the same
>     directory as the original .py file; tjhis was still working so far,
>     as it uses the same legacy pre-PEP 3147 layout;
> 
> 3. BR2_PACKAGE_PYTHON3_PY_PYC: for a .py file /foo/bar.py, the
>     corresponding .pyc file will be /foo/__pycache__/bar.pythonX.Y.pyc
>     (where X.Y is the current major.minor python version, e.g. 3.14);
>     this is what is broken now.
> 
> Add support for this layout in the size-stats script.
> 
> When we associate files to a package, we only have the original name,
> and we must construct the associated filenames. We could construct the
> path to the .pyc file manually (like we do for the legacy layout), ut
> this is brittel, and will break if/when python changes the layout.
> Instead, use importlib's helper cache_from_source(), as suggested by
> Vincent.

This approach has one annoying problem: This script is executed by the 
system python, which in my case is still python 3.14, while it needs to 
work with the host/target python layout, which is currently at 3.15.

So this can only ever accidentally match, unless we run this under 
host-python (which is all kinds of bad), if I'm understanding this 
correctly?

I think the cleanest solution here could be actually doing the 
source_from_cache() lookup (not cache_from_source) when we encounter a 
.pyc file in the tree (in build_package_size()). If that gives us a file 
that belongs to a package we attribute it to that package, otherwise we 
fall back to the existing warning "X is not part of any package".

The only not so nice part about this is then that we have two completely 
unrelated places in the file that deal with .pyc files (because this 
would need to be added in addition to the existing .pyc logic in 
add_file() and the nice get_associated_files() refactor doesn't make 
sense anymore.

Or we need to rethink the script structure more generally.

WDYT Yann?

> 
> Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
> Cc: Vincent Fazio <vfazio@xes-inc.com>
> 
> ---
> Changes v1 -> v2:
>    - use cache_from_source() rather than compute the path manually
>      (Veincent)
> ---
>   support/scripts/size-stats | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/support/scripts/size-stats b/support/scripts/size-stats
> index fdcaeaa546..c54ef7bc2c 100755
> --- a/support/scripts/size-stats
> +++ b/support/scripts/size-stats
> @@ -23,6 +23,7 @@ import argparse
>   import csv
>   import collections
>   import math
> +import importlib
>   
>   try:
>       import matplotlib
> @@ -77,7 +78,16 @@ def add_file(filesdict, relpath, abspath, pkg):
>   def get_associated_files(relpath, abspath):
>       # also check for compiled .pyc file
>       if relpath.endswith(".py"):
> +        # Legacy .pyc next to .py, or .pyc-only setup
>           yield (relpath + "c", abspath + "c")
> +        # PEP 3147 layout
> +        # importlib._bootstrap_external.cache_from_source() works on the

(If you end up sending another version, use importlib.util instead of 
the private importlib._bootstrap_external.)

> +        # path string, not on actual files being present/absent, and so
> +        # it also works for relative paths...
> +        yield (
> +            importlib._bootstrap_external.cache_from_source(relpath),
> +            importlib._bootstrap_external.cache_from_source(abspath),
> +        )
>   
>   
>   #

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
