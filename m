Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB045606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hWMaVsIM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99A1F4069D;
	Fri, 25 Dec 2026 22:40:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbOnNK4JA2vL; Fri, 25 Dec 2026 22:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 59BD240A8B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798238418;
	b=LedtAInf0Jci/VS77EP3I+kk1BNxGeHaMh+SSleUSSNuVpb5Qt52KZ4JAA5EXjJ2eQEz
	 z/tpfIOiFdsS3R0d1JM5Tx/aNUttBi+O4MwLtfQwNBx3NgfavTluStQB94aWSA2p71gH5
	 suRxPWraJsUvxYuoDfwSs6bcgg8qFsPE2M+XUtxtwrp671q4yqKqhAQ+kqztOlZVA3qyD
	 xk42Id5+b3hYX5BfUBl8E92dE14F/zVjNJYwv06GR6IoAByFVsOpmxY64z3ExWEYoZeeH
	 6OLVq4AxD+XDhO9DUJ9P1j/54nAO/m1LMMuNL8H9APWazklHSvqXPfGQXCqeUjxm6+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798238418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NZyvoC2IdF0UI1Qls52gmj10gGxlDJqRTm6DPfF9xGg=;
	b=tWfFWDK3AruqFiiUH+lsoBsZJOKBWzUn38EGhZ2gMpQYgLO4FOQUS+ACvQskVZ21rrof
	 /3RnKCYwjfsiXIW4ERiZQRsVvdaJrv4CB+LcNOf1C8uZjmrlqddl5VnO6OTntTWzGb3th
	 E91uAKNfno7yf7zFQut1mcxnlsVHnBy3zNlP64vhhfb0pchWzP36m8aqd7RnIzyrqFPHI
	 oevM0nWekTdgz2Rkm/W6LT/xvCsEcASTDYJdPf4+59JT+YJGIxnaYdzUSjQZZB5R0I0J2
	 miYVZEWRlMpRWYmBNEApr4eT8DGYJHcsDOgR9Yzr4h+7Ix5VIyQTYPGK8pdq8nWEfrQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798238418;
	bh=NZyvoC2IdF0UI1Qls52gmj10gGxlDJqRTm6DPfF9xGg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hWMaVsIMKnI6ba18ADsHNmXpDoXKuBBaU8wrNfl5JZe+zvIrDdkFt9XN5WxfqbIIf
	 DshRxD/0itFMakz/vbW0rvujkdc6X6qIGUM08X7UiuEzCCiZZ47GcNLoNOXEDwgVsm
	 rWBOlE8isXAH7qCgumvVcnVyz0bDuFW9CJR9bNqfCo03lk31u4BstN+lt0xiD/6Oad
	 MoYHED30J5cy4UnHkKrZ9Nc5lNb1gA1wM6USRSvp2DraYt9Y6xGgWElKUSb5Ij8ffV
	 J8Souj84aj5sGucrcynsdRTMsaRb09VGmeK9dzXfr0FbxNgn9eYxN3zTkZAk274kmk
	 vtiuLmII1bxQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59BD240A8B;
	Fri, 25 Dec 2026 22:40:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CE276C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:40:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E82D40A8B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:40:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Epc_xQH2Fhsc for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:40:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B76A84069D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B76A84069D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:40:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 72DAB4E41AC2;
 Fri, 25 Dec 2026 22:40:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2A166602EC;
 Fri, 25 Dec 2026 22:40:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5B72611550051; Fri, 25 Dec 2026 23:40:11 +0100 (CET)
Date: Fri, 25 Dec 2026 23:40:10 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, 
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 "Yann E . MORIN" <yann.morin@orange.com>, 
 Colin Foster <colin.foster@in-advantage.com>
Message-ID: <ay7vnuUSbPjoMxQW@windsurf>
References: <20240103002810.1055951-1-colin.foster@in-advantage.com>
 <20261121203726.3858693-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261121203726.3858693-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] support/testing/run-tests: add ability
 to run tests from external
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Sat, Nov 21, 2026 at 09:37:26PM +0100, Angelo Compagnucci wrote:
> From: Colin Foster <colin.foster@in-advantage.com>
> 
> The BR2_EXTERNAL variable can be used to keep customizations outside of
> Buildroot. There was no support for writing tests in those external
> environments.
> 
> When the BR2_EXTERNAL environment variable is set, run-tests now also
> finds the tests in the support/testing/tests folder of each
> br2-external:
> 
> - The support/testing folders of the br2-externals are added to the
>   Python path, and the tests package of Buildroot and its subpackages
>   use pkgutil.extend_path(). So the tests of the br2-externals merge in
>   the tests package: they are named and run like the Buildroot ones,
>   e.g. tests.package.test_foo.TestFoo.
> - PYTHONPATH passes these folders to the nose2 workers.
> - nose2 only discovers the tests of one folder, so run-tests gives the
>   names of the external tests to nose2, for -l and for --all.
> 
> Document it in the manual, with the two things to know:
> infra.filepath() points to the Buildroot tree, and the build of a test
> case does not use the BR2_EXTERNAL environment variable. So a test case
> that builds packages of its br2-external lists it in its br2_external
> member.
> 
> Signed-off-by: Colin Foster <colin.foster@in-advantage.com>
> Co-authored-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Thanks for working on this.

> diff --git a/docs/manual/contribute.adoc b/docs/manual/contribute.adoc
> index 6ac75fb66a..653be26543 100644
> --- a/docs/manual/contribute.adoc
> +++ b/docs/manual/contribute.adoc
> @@ -683,6 +683,35 @@ Creating a basic test case involves:
>  After creating the test script, add yourself to the +DEVELOPERS+ file to
>  be the maintainer of that test case.
>  
> +==== Test cases in a br2-external
> +
> +Test cases can also live in a br2-external tree, in its
> ++support/testing/tests/+ folder, organized like the one of Buildroot,
> +e.g. +support/testing/tests/package/test_foo.py+.
> +
> +When the +BR2_EXTERNAL+ environment variable is set, +run-tests+ finds
> +these test cases too: +run-tests -l+ lists them, and they run like the
> +Buildroot ones:
> +
> +----
> +$ BR2_EXTERNAL=/path/to/my-external support/testing/run-tests -d dl -o output_folder tests.package.test_foo.TestFoo
> +----
> +
> +These test cases use the +infra+ of Buildroot, so:
> +
> +* +infra.filepath()+ points to the Buildroot tree. To find its own
> +  files, a test case uses paths relative to its own file, e.g.
> +  +os.path.dirname(__file__)+.
> +
> +* The build of a test case does not use the +BR2_EXTERNAL+ environment
> +  variable. To build the packages of its br2-external, the test class
> +  lists it in its +br2_external+ member:
> +
> +----
> +class TestFoo(infra.basetest.BRTest):
> +    br2_external = [os.path.join(os.path.dirname(__file__), "../../../..")]
> +----

Shouldn't this rather go in the documentation of BR2_EXTERNAL rather
than in the documentation related to tests?

> +def external_tests():
> +    """Find the tests of the br2-externals, in their support/testing/tests
> +
> +    The directories are added to the Python path, so that their tests merge
> +    in the tests package. PYTHONPATH passes them to the nose2 workers.
> +    nose2 only discovers the tests of one directory, so return the names
> +    of the external tests, to give them to nose2.
> +    """
> +    tests = []
> +    for external in os.getenv("BR2_EXTERNAL", "").replace(":", " ").split():
> +        testing_dir = os.path.join(os.path.abspath(external), "support", "testing")
> +        if not os.path.isdir(os.path.join(testing_dir, "tests")):
> +            continue
> +        sys.path.append(testing_dir)
> +        os.environ["PYTHONPATH"] = os.pathsep.join(
> +            filter(None, [os.getenv("PYTHONPATH"), testing_dir]))

Why do we need this filter here?

> +        for root, _, files in os.walk(os.path.join(testing_dir, "tests")):
> +            for f in sorted(files):
> +                if f.startswith("test_") and f.endswith(".py"):
> +                    module = os.path.relpath(os.path.join(root, f[:-3]), testing_dir)
> +                    tests.append(module.replace(os.sep, "."))

Why is this all needed for external tests, but not for tests inside
Buildroot itself? We can't rely on the same discovery mechanism?

> +    return tests
> +
> +
>  def main():
>      parser = argparse.ArgumentParser(description='Run Buildroot tests')
>      parser.add_argument('testname', nargs='*',
> @@ -43,6 +67,7 @@ def main():
>  
>      script_path = os.path.realpath(__file__)
>      test_dir = os.path.dirname(script_path)
> +    ext_tests = external_tests()
>  
>      if args.list:
>          print("List of tests")
> @@ -55,7 +80,12 @@ def main():
>          if args.debug:
>              nose2_args += ["--log-level", "debug"]
>          nose2.discover(argv=nose2_args,
> -                       plugins=["nose2.plugins.collect"])
> +                       plugins=["nose2.plugins.collect"],
> +                       exit=False)
> +        if ext_tests:
> +            nose2.discover(argv=nose2_args + ext_tests,
> +                           plugins=["nose2.plugins.collect"],
> +                           exit=False)

I'm confused with what we're trying to do here. The initial
.discover() is called with "-s test_dir", so it enumerates the tests
in Buildroot proper.

What is the second nose2.discover() call doing, with all ext_tests
added to argv?

Why is exit=False now needed?

>          return 0
>  
>      if args.download is None:
> @@ -140,6 +170,13 @@ def main():
>  
>      if args.testname:
>          nose2_args += args.testname

And so this works when we want to run just one test, even if the test
is from a br2-external?

> +    elif ext_tests:
> +        # Run all the tests: first the ones of Buildroot, then the ones of
> +        # the br2-externals
> +        ok = nose2.discover(argv=nose2_args, exit=False).result.wasSuccessful()
> +        ok &= nose2.discover(argv=nose2_args + ext_tests,
> +                             exit=False).result.wasSuccessful()
> +        return 0 if ok else 1
>  
>      nose2.discover(argv=nose2_args)

Can't we merge those two cases? I.e the case of running all tests for
both the case where we have external tests and the case where we
don't?

Like:

	if args.testname:
		nose2_args += args.testname
	else:
		ok = nose2.discover(argv=nose2_args, exit=False).result.wasSuccessful()
		if ext_tests:
			ok &= nose2.discover(argv=nose2_args + ext_tests,
                             		     exit=False).result.wasSuccessful()
		return 0 if ok else 1

> diff --git a/support/testing/tests/__init__.py b/support/testing/tests/__init__.py
> index e69de29bb2..a220f8c5ba 100644
> --- a/support/testing/tests/__init__.py
> +++ b/support/testing/tests/__init__.py
> @@ -0,0 +1,2 @@
> +# Merge the tests of the br2-externals in this package, see run-tests
> +__path__ = __import__("pkgutil").extend_path(__path__, __name__)

What is this magic doing? How does this now the path of all
br2-external trees?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
