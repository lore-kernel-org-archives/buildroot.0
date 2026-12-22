Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D97606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FC4faPv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HqYU7644
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E388F80E1F;
	Tue, 22 Dec 2026 22:53:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id udPDrENGQywe; Tue, 22 Dec 2026 22:53:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4F2F80DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980032;
	b=MN4LzDwpb6eCyiQhEvU0YZagQ6sY4rUK3xuCRrGIJmtRid4GvSRvcVmttswtuNBblHLL
	 +2+Q1vgyTnQluAzQTPT+Oj1tYStrvnvQPKvJANH+lJ9oNr+rkN59VOFcCkNuQMlI6VD69
	 ubjfZxZZmX5YnaGVK/TjwhxTDg/7WQ9450kVnT6QE7DJ269RKvKfr8v3+AbWCE/xe1Mfg
	 gFJZw6k/ScMxePHO79NR58ERdaI/bMavt0QPpvxwzcxE9XRdgNtvl82NC+I/5vCzabGj+
	 CvnFnWuJgX95qfjnlQo0vwckH6QhMNLlqjYXXZ1Czy+S96PzJTGI6uUh/aP58j+x/Aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Op2RYLTcqpow0irDgpP0/tpthZG6L1Na08ih0eDANs0=;
	b=pkDlCHFhPkTAimQoMjS8A85y4b1pVVMaf/EScXqBA4M1xXUK2LC6PxPsXe9venqUkFrs
	 480AafJ/zgHzYvlz0HayGWXR3BGEvKJpMaU3UapkDSJ4vbV/WVOeSMOVO3NiKowXGOxhX
	 XpJMWSONhWDYpRxHJXOIF/egurgmOZqN70ZhS98f7VYXOxnRIE4SsqqpyYg9b4Lm3smT+
	 DGA9iEI9o3TUW9MeRpuI9yP5wAPGMlp/oK1zSQ78SzZSQrsiplc/cDBY+jbeTB5le59UD
	 BRib6dbGK3/JcBXncMG3GBQ3j8iNcHzTW6PKyKGxGPPnakV7U+MLXLgS11Z3f6yMcRQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980032;
	bh=Op2RYLTcqpow0irDgpP0/tpthZG6L1Na08ih0eDANs0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FC4faPv6UMEBBpWr2NoubIGjj6XtnbeOJ1Gssfv+3vfcFDLZv3QdWSbh1H9zfX568
	 wMPYz0/OerMnY6wL/5mAhGrcRLd50yPZ/B2mIGpZvhUcvtSN9BBIE3NNlC2p4chjtW
	 OpqTtftHA0T9FGx7GHs1Sa5muThj0ycgrNtE6CB4adggYlhldg4bb3UYvqPwQyOXW8
	 +g8cI38RaBo5Ll9bn+IgvZlVgQqNAcnxMzACxCnPIBgdXHvbK0dZa+DQISeDhH6mEj
	 z9xosMtETFGw4imgObjw1Fcy14xuRfG7lJ6ELChCitlrN5zZ8CNz8KXKqalfxtuc5r
	 LVJ0MFUh3yeaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4F2F80DAC;
	Tue, 22 Dec 2026 22:53:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC8EE352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B2041403F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hP_1SqYxixLo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8BCC3403CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HqYU7644
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8BCC3403CE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:50 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8juxSCwXW4Wdg8juxf52z; Tue, 22 Dec 2026 23:53:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980030; bh=sBlSRDieowdhonqT07DcVf8R2e/Kg3sTqdsCFNrCbRU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=HqYU7644Rim5mAugmy+2iVl1HEgTsWYgOJxxCLLLEUsCWClfRZt1tGSHjIMq13reL
 nCZDBiTBSxEF4MxDyw2zV78nRnwSkhwQJr9H6LsDPO+3gO2ZHpFuTTI/NgRSU9Cjo2
 uvoY6yg6altkWkK3tX6v9cB328VZytZZHIEvGS+jCGYm4ffokugtH+4WgBu+xFet8I
 dfIBIfsWuwhQH/qwhqoU+ujHtkq69q7f5nbMQ23+j27ZeZ/uJAMMor8c73MiRUU0dM
 ZExkifxWIfNLXi2jxCzgjEDqq5tlEVPHzmayIDCGawkMdDN/Ix2NlN74ks7Hgbvru9
 G/Q6O2IjTRA7Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Martin Bachmann <martin.bachmann@designwerk.com>
Cc: buildroot@buildroot.org,
	James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 23:53:49 +0100
Message-ID: <20261222225349.1490977-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ZR0P278MB08692A2F9F236892E04974FB8B7FA@ZR0P278MB0869.CHEP278.PROD.OUTLOOK.COM>
References: <ZR0P278MB08692A2F9F236892E04974FB8B7FA@ZR0P278MB0869.CHEP278.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKYv/efFT/40bUPFRu4GDTqAFE7F+DjEEOcObXWrL2gT00V+H4gOubnOWiuvK4zeCJHquS6jfmiP6+tkdt/7910T8ZycKvUNoLyl1RBQoUfeEPYDj2ZI
 1m68cNesi9d5AojVXtXQIU4bfbeW6SbUVcrztCHJfE08lS6EqC6veG/PgL+vbKAJhs9dzDAdkVMognWDc5UO2eA3noy4qHsYfxT0bcp77PT332MghQ8luNUA
 HLBtqaQxz8X5s2TfygRdxaLKaAgrd7zeQn3eJTORXUXCNnaUbIhXD7iJ4sG1l8MsuRPdiWfacJ9SOOFZpifP2w==
Subject: Re: [Buildroot] [PATCH v1 1/1] package/python-pyzmq: bump to
 version 27.1.0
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Martin,

On 03/03/2026, Martin Bachmann wrote:
> PyZMQ is relicensed under BSD-3-Clause since version 26. For details see RELICENSE/README.md.
> The new version uses pyproject.toml with scikit-build-core instead of the setup.py.

I've build tested it on top of current master (033496e3b6) with
bootlin-x86-64-glibc, together with your scikit-build-core patch.
It fails: first in host-python-scikit-build-core (wrong setup type,
see my reply there). With that fixed, pyzmq fails with:

  ERROR Unmet dependencies (checked against .../host/bin/python3):
  	ninja>=1.5
  		wanted: >=1.5
  		found: not installed

scikit-build-core asks for the ninja (and cmake) Python packages when
it can't find the tools in the PATH, so the package needs:

  PYTHON_PYZMQ_DEPENDENCIES = \
  	$(BR2_CMAKE_HOST_DEPENDENCY) \
  	host-ninja \
  	host-python-cython \
  	host-python-packaging \
  	host-python-scikit-build-core \
  	zeromq

With that it builds on bootlin-x86-64-glibc and bootlin-armv7-glibc:
_zmq.cpython-315-arm-linux-gnueabihf.so is an ARM binary, linked to
libzmq.so.5 only, without RPATH, and CMake finds the staging libzmq
4.3.5 through pkg-config. I haven't tested it at runtime.

Other remarks:

> +	select BR2_PACKAGE_HOST_PYTHON_SCIKIT_BUILD_CORE

not needed: a build dependency in the .mk is enough, and if the
Config.in.host of scikit-build-core goes away, this select would point
to nothing.

> +PYTHON_PYZMQ_DEPENDENCIES = \
> +        host-python-cython \

the .mk is indented with spaces instead of tabs here and in
PYTHON_PYZMQ_BUILD_OPTS (check-package complains).

> +sha256  c0cf5f5c03f8d6772f7a271df1cb671054578bd3d79527c72fc1f28f8cc72a7a  LICENSE.md

OK, I get the same hash: it's the same text as the old LICENSE.BSD.
The relicensing to BSD-3-Clause only is right, and the 0001 patch is
no longer needed since detect.py is gone.

Also, 27.3.0 is out, you could bump to that. Since this depends on the
new host-python-scikit-build-core, please send both as one series.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
